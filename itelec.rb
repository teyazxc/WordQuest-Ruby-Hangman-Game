class WordQuest
  def initialize
    @word = words.sample
    @word_teaser = ""
    @wrong_guesses = []

    @word.first.size.times { @word_teaser += "_ " }
  end

 print "⠀⠀⠀⠀⢀⣠⣤⣴⣶⣶⣤⣤⡀⠉⠢⡀⠀⠀⠈⣠⣤⣤⣤⣤⠀⠀⠇⠀⠀⠀⣤⣤⣤⣤⣤⠀⠀⠏⣠⣤⣤⣤⣤⣤⠀⠀⢠⣤⣤⣤⣤⣤⣤⣤⣤⣤⠀⠀⢠⣤⣤⣤⠀⠀⡇
⠀⡀⢀⣴⣿⣿⣿⠿⠿⠿⢿⣿⡿⠃⠀⠱⠀⠀⣰⣿⣿⣿⣿⣿⡇⢀⢸⠀⠀⢰⣿⣿⣿⣿⣿⡇⠀⢠⣿⣿⣿⣿⣿⡇⠀⠀⣿⣿⣿⣿⣿⣿⠿⠿⠿⠏⠀⠀⣾⣿⣿⡏⠀⢸⠁
⡀⢠⣿⣿⣿⠏⠀⠀⠀⠀⠀⠉⠀⠀⠀⢶⠃⣼⣿⣿⡟⢹⣿⣿⣿⡏⠸⡄⡀⣼⣿⣿⣿⣿⣿⡇⢀⣿⣿⡏⣿⣿⣿⠁⠀⢠⣿⣿⣿⣇⣀⣀⣀⣀⠀⠀⠀⠀⣿⣿⣿⠁⠀⡏⠀
⢀⣿⣿⣿⡟⠀⠀⣼⣿⣿⣿⣿⣿⠀⠀⠁⣼⣿⣿⡟⠀⢸⣿⣿⣿⡅⠂⡷⢀⣿⣿⡟⣿⣿⣿⡇⣼⣿⡿⢸⣿⣿⡏⠀⠀⣸⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⢸⣿⣿⡏⠀⢰⠀⠀
⠘⣿⣿⣿⣧⠀⠀⠛⠛⢻⣿⣿⡏⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⡗⠀⠄⢸⣿⣿⠇⢻⣿⣿⣿⣿⡿⠁⣾⣿⣿⠃⠀⠀⣿⣿⣿⡏⠉⠉⠉⠉⠁⠀⠀⠀⠸⠟⠛⠁⠀⠮⠀⠀
⠀⠹⣿⣿⣿⣷⣤⣤⣴⣾⣿⣿⠃⢀⣾⣿⣿⣏⠍⠭⠟⠋⢻⣿⣿⣷⠶⠂⣿⣿⣿⠀⢸⣿⣿⣿⣿⠃⢨⣿⣿⣿⠀⠀⢸⣿⣿⣿⣷⣶⣶⣶⣶⣶⡆⠀⢰⣶⣶⣶⠀⠀⡇⠀⠀
⢆⠀⠙⠙⠛⠿⠿⠿⠿⠛⠋⠁⠀⠚⠛⠛⠋⠀⢠⠤⠤⡀⠘⠛⠛⠛⠀⠐⠛⠛⠋⠀⠘⠛⠛⠛⠃⠀⠘⠛⠛⠃⠀⠀⠚⠛⠛⠛⠛⠛⠛⠛⠛⠛⠀⠀⠚⠛⠛⠋⠀⢰⠀⠀⠀
⠀⠑⠤⢄⡀⠀⠀⠀⣀⣀⣄⣀⣀⣀⣀⣀⣀⡠⠃⠀⠀⣇⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⡀⠀⠀⠀"
 def show_rules
  puts "\n✎ ┊  GAME RULES  ┊"
  puts "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  puts "1. A random word will be chosen."
  puts "2. The word is hidden using underscores (_)."
  puts "3. Guess ONE letter at a time."
  puts "4. Correct guesses reveal the letter(s) in the word."
  puts "5. Wrong guesses reduce your lives."
  puts "6. Repeating a guess is not allowed."
  puts "7. Type 'exit' anytime to quit the game."
  puts "8. Guess the word before your lives run out to win!"
  puts "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n"
end

def words
    [
      ["keyboard", "Used to type letters, numbers, and symbols"],
      ["monitor", "Display text, images, and videos from the computer"],
      ["router", "Connects devices to the internet"],
      ["cpu", "The brain of the computer"],
      ["internet", "A global network that connects computers worldwide"],
      ["algorithm", "Step-by-step instructions in programming"],
      ["software", "Used to create programs"],
      ["database", "A collection of data sorted electronically"],
      ["virus", "Harmful program that damages computer systems"],
      ["javascript", "A language used to build websites"]
    ]
  end

  
  def begin
    puts "\n               Welcome to Word Quest!👾⁺˚⋆｡°✩₊"
    show_rules
    choose_difficulty
    puts "\nNew game started..... Your word has #{@word.first.size} characters."
    puts "\nTo exit at any point, type 'exit'."
    print_teaser
    puts "Clue: #{@word.last}"

    make_guess
  end


  def choose_difficulty
    puts "Choose difficulty: easy, medium, hard"
    print "\nEnter level: "
    case gets.chomp.downcase
    when "easy"
      @lives = 10
    when "medium"
      @lives = 7
    when "hard"
      @lives = 5
    else
      puts "\nInvalid choice, defaulting to easy."
      @lives = 10
    end
  end

 
  def print_teaser(last_guess = nil)
    update_teaser(last_guess) unless last_guess.nil?
    puts "\nWord: #{@word_teaser}"
  end

 
  def update_teaser(last_guess)
    new_teaser = @word_teaser.split

    new_teaser.each_with_index do |letter, index|
      if letter == '_' && @word.first[index] == last_guess
        new_teaser[index] = last_guess
      end
    end

    @word_teaser = new_teaser.join(' ')
  end


  def make_guess
    if @lives > 0
      print "\nEnter a letter: "
      guess = gets.chomp.downcase

      if guess == "exit"
        puts "\nThank you for playing! ♡⸜(ˆᗜˆ˵ )⸝♡"
        return
      elsif guess.length != 1 || !('a'..'z').include?(guess)
        puts "\nInvalid input. Please enter a single letter."
        make_guess
        return
      elsif @wrong_guesses.include?(guess) || @word_teaser.include?(guess)
        puts "\nYou already guessed '#{guess}'. Try a different letter."
        make_guess
        return
      end

      if @word.first.include?(guess)
        puts "\nCorrect!"
        print_teaser(guess)
        if @word.first == @word_teaser.split.join
          puts "\nCongratulations! You guessed the word!✧⁺⸜(･ ᗜ ･ )⸝⁺✧"
          play_again?
        else
          make_guess
        end
      else
        @lives -= 1
        @wrong_guesses << guess
        puts "\nWrong guess. Lives left: #{@lives}⚠︎. Wrong guesses: #{@wrong_guesses.join(', ')}"
        make_guess
      end
    else
      puts "\nGame Over! The word was: #{@word.first}"
      play_again?
    end
  end

  
  def play_again?
    puts "\nDo you want to play again? (y/n)"
    answer = gets.chomp.downcase
    if answer == "y"
      game = WordQuest.new
      game.begin
    else
      puts "\nThanks for playing!♡⸜(ˆᗜˆ˵ )⸝♡"
    end
  end
end


game = WordQuest.new
game.begin
