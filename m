From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Sat, 25 Jun 2022 22:47:41 +0000
Message-ID: <179019.c1166373830@nixpkgs.nixlore.dev>
In-Reply-To: <179019@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#issuecomment-1166373830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either we mark the package broken on aarch64 or remove the x86 only flags:


```
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/52wfs5n7vx8yyq5d7l0r734p78hn0wmd-bash-5.1-p16/bin/bash PREFIX=\$\(out\)
       > gcc -Wall -O3 -I src -msse2 -mfpmath=sse -std=c11 -D LIBHL_EXPORTS -m64 -fPIC -pthread -fno-omit-frame-pointer -o include/pcre/pcre_chartables.o -c include/pcre/pcre_chartables.c
       > gcc: error: unrecognized command line option '-msse2'
       > gcc: error: unrecognized command line option '-mfpmath=sse'
       > gcc: error: unrecognized command line option '-m64'
       > make: *** [Makefile:143: include/pcre/pcre_chartables.o] Error 1
```
