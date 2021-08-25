From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc isn't built on Hydra due to exceeding the log limit
Date: Wed, 25 Aug 2021 05:24:45 +0000
Message-ID: <135605.c905193649@nixpkgs.nixlore.dev>
In-Reply-To: <135605@nixpkgs.nixlore.dev>
References: <135605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135605#issuecomment-905193649
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From doing local rebuilds of this package and noting how much output it gives, the long logs are from echoing back the compiler commands from make when compiling all of the soft float routines for each different AVR chip. It started dumping all this output when we moved from GCC 9 to GCC 10. Looking at the logs prior to that version bump, make must have been quiet because I see no compiler commands getting echoed back.

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/gcc/10/default.nix#L148-L152

Is it possible to add something like `-s` here?
