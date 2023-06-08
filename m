From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foomatic-db-engine missing database
Date: Thu, 08 Jun 2023 08:33:53 +0000
Message-ID: <236450.c1582140941@nixpkgs.nixlore.dev>
In-Reply-To: <236450@nixpkgs.nixlore.dev>
References: <236450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236450#issuecomment-1582140941
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your printer's ppd file might already be contained in the package `foomatic-db-ppds` (or in the unfree alternative `foomatic-db-ppds-withNonfreeDb`).  You can build/fetch that package with `nix-build '<nixpkgs>' -A foomatic-db-ppds -o ./foomatic-db-ppds` (will create a symlink `foomatic-db-ppds` in the CWD), then look around in the directory `foomatic-db-ppds/share/cups/model/foomatic-db-ppds/`.  To use such a ppd file, you might want to use the [NixOS option `hardware.printers.ensurePrinters.*.model`](https://search.nixos.org/options?channel=unstable&show=hardware.printers.ensurePrinters.*.model&from=0&size=50&sort=relevance&type=packages&query=hardware.printers).

If this does not work for you, or you'd like to use the `foomatic-db-engine` package directly for other reasons, you have to obtain at least the `foomatic-db` package and provide its path to the engine via the environment variable `FOOMATICDB`:
```shell
nix-build '<nixpkgs>' -A foomatic-db -o ./foomatic-db  # will create a symlink `foomatic-db` in the CWD
nix-shell -p foomatic-db-engine
FOOMATICDB=$PWD/foomatic-db/share/foomatic foomatic-searchprinter Phaser
```
If you want the content of `foomatic-db-nonfree` included in the database, or if you need to use this environment very often, you can prepare a `shell.nix` file with this content:

shell.nix```nix
{ pkgs ? import <nixpkgs> {} }:

let

  foomatic-db-combined = pkgs.buildEnv {
    name = "foomatic-db-combined";
    pathsToLink = [ "/share/foomatic" ];
    paths = [
      pkgs.foomatic-db
      #pkgs.foomatic-db-nonfree  # add for nonfree data
    ];
  };

in

pkgs.mkShell {
  packages = [ pkgs.foomatic-db-engine ];
  shellHook = "export FOOMATICDB=${foomatic-db-combined}/share/foomatic";
}
```
With this file in the CWD, you can just start `nix-shell` and have a working foomatic db engine available.

The database for the engine is in separate packages and not hardcoded into the engine package as there are multiple ways combine those database packages to a working database.  Also, it should be possible to use a modified/different database.
