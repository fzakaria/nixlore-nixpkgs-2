From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Sat, 10 Sep 2022 10:25:25 +0000
Message-ID: <172347.c1242696273@nixpkgs.nixlore.dev>
In-Reply-To: <172347@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#issuecomment-1242696273
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims b1149dc3031fc7d0994ae990f495a27a490725d8 `cmake: add check-pc-files hook to check broken pc files` broke `glslang` build on `staging`:

```
$ nix build -f. -L glslang
...
glslang> checking for references to /build/ in /nix/store/a7g64d1ghjr5qxvrvmp11dna9cf29nvs-glslang-1.3.224.1...
glslang> Broken paths found in a .pc file! /nix/store/a7g64d1ghjr5qxvrvmp11dna9cf29nvs-glslang-1.3.224.1/lib/pkgconfig/SPIRV-Tools.pc
glslang> The following lines have issues (specifically '//' in paths).
glslang> 3:libdir=${prefix}//nix/store/a7g64d1ghjr5qxvrvmp11dna9cf29nvs-glslang-1.3.224.1/lib
glslang> 4:includedir=${prefix}//nix/store/a7g64d1ghjr5qxvrvmp11dna9cf29nvs-glslang-1.3.224.1/include
glslang> It is very likely that paths are being joined improperly.
glslang> ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"
glslang> Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details.
```
