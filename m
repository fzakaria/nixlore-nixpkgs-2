From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doas and Sudo broken on nixos.
Date: Sat, 02 Oct 2021 11:01:05 +0000
Message-ID: <113530.c932732812@nixpkgs.nixlore.dev>
In-Reply-To: <113530@nixpkgs.nixlore.dev>
References: <113530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113530#issuecomment-932732812
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **sudo** gives this error: `sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set`

same here

fixed by
```diff
-    PATH=${lib.makeBinPath [ cowsay ]}
+    PATH=$PATH:${lib.makeBinPath [ cowsay ]}
```
this bug can produce 3 different errors:
```
sudo: No such file or directory
sudo: command not found
sudo: /nix/store/*-sudo-*/bin/sudo must be owned by uid 0 and have the setuid bit set
```
```nix
/*
nix-build --show-trace -E 'with import <nixpkgs> { }; callPackage ./default.nix { }' && { \
./result/bin/test-1.sh ; \
./result/bin/test-2.sh ; \
./result/bin/test-3.sh ; \
./result/bin/test-4.sh ; \
./result/bin/test-5.sh ; }
*/

{ lib, stdenv, writeShellScript, sudo, cowsay }:

let
  # working
  test-1-sh = writeShellScript "test-1.sh" ''
    echo "# test 1"
    PATH=$PATH:${lib.makeBinPath [ ]}
    echo "hello world" | sudo cat
  '';

  # working
  test-2-sh = writeShellScript "test-2.sh" ''
    echo "# test 2"
    PATH=$PATH:${lib.makeBinPath [ sudo ]}
    echo "hello world" | sudo cat
  '';

  # sudo: No such file or directory
  test-3-sh = writeShellScript "test-3.sh" ''
    echo "# test 3"
    echo "old PATH = $PATH"
    PATH=${lib.makeBinPath [ ]} # bug: the $PATH from writeShellScript is replaced
    echo "new PATH = $PATH"
    echo "hello world" | sudo cat
  '';

  # sudo: command not found
  test-4-sh = writeShellScript "test-4.sh" ''
    echo "# test 4"
    echo "old PATH = $PATH"
    PATH=${lib.makeBinPath [ cowsay ]} # bug: the $PATH from writeShellScript is replaced
    echo "new PATH = $PATH"
    echo "hello world" | sudo cat
  '';

  # sudo: /nix/store/*-sudo-1.9.7p2/bin/sudo must be owned by uid 0 and have the setuid bit set
  test-5-sh = writeShellScript "test-5.sh" ''
    echo "# test 5"
    PATH=${lib.makeBinPath [ sudo ]} # bug: the $PATH from writeShellScript is replaced
    echo "hello world" | sudo cat
  '';
in

stdenv.mkDerivation {
  name = "test-sudo-setuid-bug";
  src = ./.;
  installPhase = ''
    mkdir -p $out/bin
    cp ${test-1-sh} $out/bin/test-1.sh
    cp ${test-2-sh} $out/bin/test-2.sh
    cp ${test-3-sh} $out/bin/test-3.sh
    cp ${test-4-sh} $out/bin/test-4.sh
    cp ${test-5-sh} $out/bin/test-5.sh
  '';
}
```
