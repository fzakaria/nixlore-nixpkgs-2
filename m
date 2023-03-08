From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Wed, 08 Mar 2023 03:01:24 +0000
Message-ID: <219567.c1459241963@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1459241963
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hacked something quick together in an attempt to get a feeling how many packages are affected :)
```nix
let
  pkgs = import <nixpkgs> { };
  lib = pkgs.lib;

  dbFile = builtins.storePath <nixpkgs/programs.sqlite>;
  dbJson = pkgs.runCommand "json" { } ''
    ${lib.getExe pkgs.sqlite} ${dbFile} '.mode json' '
      SELECT package, system, json_group_array(name) AS names
      FROM Programs
      WHERE system = "x86_64-linux"
      GROUP BY package, system;
    ' > $out
  '';

  programs = lib.importJSON dbJson;
  mainProgram = x: x.meta.mainProgram or (lib.getName x);
  exe = e: mainProgram (lib.getAttrFromPath (lib.splitString "." e) pkgs);
in

pkgs.writeText "missing"
  (
    builtins.toJSON
      (lib.filter
        (
          row:
          (lib.filter
            (bin: bin == exe row.package)
            (builtins.fromJSON row.names)
          ) == [ ]
        )
        programs)
  )
```
```
❯ nix-build -I nixpkgs=channel:nixos-unstable file.nix
/nix/store/548jlinnphj8xy9mly5zpsncvb5rin1i-missing
❯ jq length result
5529
```
I expected it to be much worse :sweat_smile:

Still, too many to fix manually imho :o
