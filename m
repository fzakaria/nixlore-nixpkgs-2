From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvpaper: init at 1.2.1
Date: Tue, 09 Aug 2022 12:03:58 +0000
Message-ID: <185745.r1066600551@nixpkgs.nixlore.dev>
In-Reply-To: <185745@nixpkgs.nixlore.dev>
References: <185745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185745#pullrequestreview-1066600551
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Binaries seems fine:
```
[nix-shell:~/.cache/nixpkgs-review/pr-185745]$ ./results/mpvpaper/bin/mpvpaper
[-] Not enough args passed
Usage: mpvpaper [options] <output> <url|path filename>

Example: mpvpaper -vs -o "no-audio loop" DP-2 /path/to/video

Options:
--help         -h              Displays this help message
--verbose      -v              Be more verbose
--fork         -f              Forks mpvpaper so you can close the terminal
--auto-pause   -p              Automagically* pause mpv when the wallpaper is hidden
                               This saves CPU usage, more or less, seamlessly
--auto-stop    -s              Automagically* stop mpv when the wallpaper is hidden
                               This saves CPU/RAM usage, although more abruptly
--slideshow    -n SECS         Slideshow mode plays the next video in a playlist every ? seconds
                               And passes mpv options "loop loop-playlist" for convenience
--layer        -l LAYER        Specifies shell surface layer to run on (background by default)
--mpv-options  -o "OPTIONS"    Forwards mpv options (Must be within quotes"")

* See man page for more details

[nix-shell:~/.cache/nixpkgs-review/pr-185745]$ ./results/mpvpaper/bin/mpvpaper-holder
Usage: mpvpaper-holder <mpvpaper options>
Description:
mpvpaper-holder acts as a lean gate keeper before mpvpaper can run

It's sole purpose is to check if there is:
Any program that is running from the stoplist file
- Set in "~/.config/mpvpaper/stoplist"
And if the wallpaper needs to be seen when drawn
- Set with "-s" or "--auto-stop" mpvpaper option
```
Man files are also present.

License is right.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
