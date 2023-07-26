From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrappers inconsistently treats `-idirafter` between native and cross-compilers
Date: Wed, 26 Jul 2023 06:24:11 +0000
Message-ID: <245455.c1651053433@nixpkgs.nixlore.dev>
In-Reply-To: <245455@nixpkgs.nixlore.dev>
References: <245455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245455#issuecomment-1651053433
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it does seem to be a regression. `22.05` does not fail:
```
$ nix shell github:NixOS/nixpkgs/release-22.05#pkgsCross.aarch64-multiplatform.stdenv.cc
$$ cat stdio.h
#error "DO NOT INCLUDE ME"[nz] /tmp:
$$ printf "#include <stdio.h>" | aarch64-unknown-linux-gnu-gcc -E - -o - -idirafter . >/dev/null; echo $?
0
```
