# ts implementation is incomplete
class ExamplerEs
    def run(fpath)
        File.readlines(fpath).each do |line|
            parse(line.strip)
        end
    end

    def void
        print ""
    end

    def parse(line)
        case line
        when /^html5.init;/
            File.write("out.html", "<!DOCTYPE html>", mode: "a")
        when /^\/\*(.+)\*\//
            void
        when ""
            void
        else
            puts "Error: Syntax Error: Unknown Instruction: #{line} *PARSE;ERROR*"
        end
    end
end
if ARGV[0]
    ExamplerEs.new.run(ARGV[0])
else
    puts "Usage: ruby template.rb script.typetemplatescript"
end