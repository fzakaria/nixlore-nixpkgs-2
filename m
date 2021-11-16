From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Tue, 16 Nov 2021 14:16:04 +0000
Message-ID: <142319.c970316387@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-970316387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `writeShellScript` from zigbee2mqtt's arguments leads to this error. Same for isso.

```
❯ nom-build -A zigbee2mqtt --show-trace
error: anonymous function at /home/hexa/git/nixos/master/pkgs/servers/zigbee2mqtt/node-env.nix:3:1 called with unexpected argument 'writeShellScript'

       at /home/hexa/git/nixos/master/pkgs/servers/zigbee2mqtt/node.nix:8:13:

            7| let
            8|   nodeEnv = import ./node-env.nix {
             |             ^
            9|     inherit (pkgs) lib stdenv python2 util-linux runCommand writeTextFile writeShellScript;

       … while evaluating the attribute 'package'

       at /home/hexa/git/nixos/master/pkgs/servers/zigbee2mqtt/node-packages.nix:10091:3:

        10090|   tarball = nodeEnv.buildNodeSourceDist args;
        10091|   package = nodeEnv.buildNodePackage args;
             |   ^
        10092|   shell = nodeEnv.buildNodeShell args;

       … while evaluating anonymous lambda

       at /home/hexa/git/nixos/master/pkgs/servers/zigbee2mqtt/default.nix:1:1:

            1| { pkgs, stdenv, dataDir ? "/opt/zigbee2mqtt/data", nixosTests }:
             | ^
            2| let

       … from call site

       at /home/hexa/git/nixos/master/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /home/hexa/git/nixos/master/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /home/hexa/git/nixos/master/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /home/hexa/git/nixos/master/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /home/hexa/git/nixos/master/pkgs/top-level/all-packages.nix:33316:17:

        33315|
        33316|   zigbee2mqtt = callPackage ../servers/zigbee2mqtt { };
             |                 ^
        33317|
```
