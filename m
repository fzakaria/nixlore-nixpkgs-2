From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frotz: 2.53 -> 2.54
Date: Fri, 22 Apr 2022 22:32:11 +0000
Message-ID: <169849.r950644044@nixpkgs.nixlore.dev>
In-Reply-To: <169849@nixpkgs.nixlore.dev>
References: <169849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169849#pullrequestreview-950644044
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm able to build and run it on a linux machine, but not a darwin one.  I think the makefile needs to be patched to not expect `brew prefix`.

```
 nix build github:r-ryantm/nixpkgs/auto-update/frotz#frotz -L
frotz> unpacking sources
frotz> unpacking source archive /nix/store/7ragmwrhmkzmf781and4v3fhkmf7721d-source
frotz> source root is source
frotz> patching sources
frotz> configuring
frotz> no configure script, doing nothing
frotz> building
frotz> build flags: SHELL=/nix/store/vgjv7263732i5s34g40iwlw0avwp2s6j-bash-5.1-p16/bin/bash CC=cc CFLAGS=-D_DEFAULT_SOURCE\ -D_XOPEN_SOURCE=600 LDFLAGS=-lncursesw\ -ltinfo
frotz> /nix/store/vgjv7263732i5s34g40iwlw0avwp2s6j-bash-5.1-p16/bin/bash: line 1: brew: command not found
frotz> stat: invalid option -- '%'
frotz> Try 'stat --help' for more information.
frotz> Makefile:220: *** no ncurses6-config found. Install Homebrew and brew install ncurses, or set CURSES_CONFIG yourself.  Stop.
```
