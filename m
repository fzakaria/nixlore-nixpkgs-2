From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: revert "do not install sys-include headers for cross-compilers."
Date: Wed, 26 Jul 2023 16:28:59 +0000
Message-ID: <245550.c1652144511@nixpkgs.nixlore.dev>
In-Reply-To: <245550@nixpkgs.nixlore.dev>
References: <245550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245550#issuecomment-1652144511
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated the fix helped for a smaller test:
```
$ nix shell -f. pkgsCross.aarch64-multiplatform.stdenv.cc
$$ touch stdio.h
$$ printf "#include <stdio.h>" | aarch64-unknown-linux-gnu-gcc -E - -o - -idirafter . >/dev/null; echo $?
0
```
