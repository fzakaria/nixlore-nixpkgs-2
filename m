From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Thu, 01 Aug 2024 15:25:01 +0000
Message-ID: <177908.c2263349565@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-2263349565
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apptainer has merged a PR that allows to use apptainer to build containers in the Nix sandbox:
https://github.com/apptainer/apptainer/pull/2394

With that change, it's possible to build containers with
```
$ nix-build
```
default.nix:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.callPackage ./make-container.nix {
  inherit pkgs;
  contents = with pkgs; [
    busybox
    nginx
  ];
}
```
make-apptainer.nix
```
{ apptainer ? pkgs.apptainer, contents, pkgs }:
pkgs.runCommand "make-container" {} ''
  closureInfo=${pkgs.closureInfo { rootPaths = contents ++ [ pkgs.bashInteractive ]; }}
  set -x
  mkdir -p $out/r/{bin,etc,dev,proc,sys,usr,var/log}
  cd $out/r
  cp -na --parents $(cat $closureInfo/store-paths) .
  touch etc/{passwd,group,resolv.conf}
  ln -s /bin usr/
  ln -s ${pkgs.bashInteractive}/bin/bash bin/sh
  for p in ${pkgs.lib.concatStringsSep " " contents}; do
    ln -sn $p/bin/* bin/ || true
  done
  touch $out/apptainer.conf $out/resolv.conf
  export HOME=$out
  find . -ls
  ${apptainer}/bin/apptainer --config $out/apptainer.conf --debug --verbose build -B $out/resolv.conf:/etc/resolv.conf --disable-cache --fakeroot $out/container.sif $out/r
''
```
This copies the closure of $contents to $out/r, links all bin/* to /bin/, creates dummy apptainer.conf and resolv.conf files, and finally runs apptainer build.
