From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Fri, 03 Jul 2020 11:16:31 +0000
Message-ID: <91084.c653496223@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-653496223
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found some weird regression:
```bash
$ cat ./test.nix
{ pkgs }:
let
  testFile = pkgs.writeText "test.conf" ''
    some data
  '';
  test = pkgs.writeShellScriptBin "test" ''
    set -e

    ${pkgs.coreutils}/bin/cat ${testFile}
    ${pkgs.coreutils}/bin/ls -l ${testFile}
    ${pkgs.utillinux}/bin/hexdump ${testFile}
  '';
in
pkgs.dockerTools.buildLayeredImage {
  name = "test";
  tag = "latest";
  contents = test;
  config = {
    Cmd = [ "/bin/test" ];
  };
}
$ docker load -i $(nix-build -E 'with import <nixpkgs> { }; callPackage ./test.nix { }')
$ docker run --rm -it test:latest
-r--r--r-- 1 0 0 10 Jan  1  1970 /nix/store/xgbvc06x2qqw4pxysx1s50rc4s2r40ym-test.conf
0000000 0000 0000 0000 0000 0000
000000a
```
Without this change:
```bash
$ docker run --rm -it test:latest
some data
-r--r--r-- 1 0 0 10 Jan  1  1970 /nix/store/y4jabd8y6cgy2q8zj23q65isjglnfp2s-test.conf
0000000 6f73 656d 6420 7461 0a61
000000a
```
