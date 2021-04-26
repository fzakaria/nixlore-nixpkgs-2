From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: -nostdlib does not imply -nostdinc++
Date: Mon, 26 Apr 2021 03:00:13 +0000
Message-ID: <111970.c826467915@nixpkgs.nixlore.dev>
In-Reply-To: <111970@nixpkgs.nixlore.dev>
References: <111970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111970#issuecomment-826467915
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke `darwin.network_cmds` by including a c++ library with a module map when compiling a c program. This package is doing something weird by enabling modules with `-fmodules` and setting the language via `-x c`. I don't know if this is a sensible configuration, but it compiles without error on system clang.

Short reproduction (observed on x86_64-linux and x86_64-darwin):
```
nix run -f . llvmPackages.tools.libcxxClang -c clang -fmodules -x c -c <(echo "#include <string.h>")
```
