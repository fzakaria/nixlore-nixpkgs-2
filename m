From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quich: init at 3.1.0
Date: Fri, 02 Apr 2021 12:37:30 +0000
Message-ID: <118286.c812511927@nixpkgs.nixlore.dev>
In-Reply-To: <118286@nixpkgs.nixlore.dev>
References: <118286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118286#issuecomment-812511927
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build, macos 10.14:

```
  unpacking source archive /nix/store/kh5jxp3gxlfxqjgl4b2m4xnha9i869ih-source
  source root is source
  patching sources
  configuring
  no configure script, doing nothing
  building
  build flags: SHELL=/nix/store/74shlfgb18717ixjlpivpxd7iqcyhyn5-bash-4.4-p23/bin/bash DESTDIR= PREFIX=\$\(out\)
  gcc -o quich src/helper.c src/parser.c src/lexer.c src/variable.c src/quich.c -lm -std=c99 -pedantic -Wall -Wextra -Wmissing-prototypes -Wstrict-prototypes -Wold-style-definition 
  /nix/store/74shlfgb18717ixjlpivpxd7iqcyhyn5-bash-4.4-p23/bin/bash: gcc: command not found
  make: *** [Makefile:13: quich] Error 127
```

We either need to patch `${stdenv.cc.targetPrefix}cc` in there or disable for darwin.
