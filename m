From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crystal:_1.2.2_=E2=86=92_1.3.2?=
Date: Wed, 26 Jan 2022 18:07:55 +0000
Message-ID: <156882.c1022457710@nixpkgs.nixlore.dev>
In-Reply-To: <156882@nixpkgs.nixlore.dev>
References: <156882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156882#issuecomment-1022457710
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Could not locate compatible llvm-config`

This seems like a missing extra dependency that wasn't needed on previous versions.

I was searching for that on nixpkgs and seems to require some env and `llvm.dev`:

```
rg llvm-config pkgs/development/ -C 2                                          Wed 26 Jan 2022 12:05:39 PM CST
pkgs/development/python-modules/llvmlite/default.nix
33-  '';
34-
35:  # Set directory containing llvm-config binary
36-  preConfigure = ''
37:    export LLVM_CONFIG=${llvm.dev}/bin/llvm-config
38-  '';
39-

pkgs/development/ocaml-modules/bap/curses_is_ncurses.patch
9-libcurses compatibility shim.
10-
11:Overall, we should get -l flags from llvm-config, not attempt to
12-shoehorn them in later, as this is fragile.
13----

pkgs/development/ocaml-modules/bap/default.nix
69-  '';
70-
71:  configureFlags = [ "--enable-everything ${disableIda}" "--with-llvm-config=${llvm.dev}/bin/llvm-config" ];
72-
73-  meta = with lib; {
```
