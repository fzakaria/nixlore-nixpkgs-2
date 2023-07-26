From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fx_cast_bridge: adopt buildNpmPackage; rename to fx-cast-bridge
Date: Wed, 26 Jul 2023 16:55:44 +0000
Message-ID: <245562.c1652181997@nixpkgs.nixlore.dev>
In-Reply-To: <245562@nixpkgs.nixlore.dev>
References: <245562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245562#issuecomment-1652181997
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a build error for Firefox. It seems that the package name change is breaking it.

```
error:
       … from call site

         at /home/kevincox/.cache/nixpkgs-review/pr-245562/nixpkgs/pkgs/top-level/all-packages.nix:35397:16:

        35396|   betterbird-unwrapped = callPackage ../applications/networking/mailreaders/betterbird { };
        35397|   betterbird = wrapThunderbird betterbird-unwrapped {
             |                ^
        35398|     desktopName = "Betterbird";

       … while calling anonymous lambda

         at /home/kevincox/.cache/nixpkgs-review/pr-245562/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix:4:1:

            3| browser:
            4| args:
             | ^
            5|

       … from call site

         at /home/kevincox/.cache/nixpkgs-review/pr-245562/nixpkgs/pkgs/top-level/all-packages.nix:36131:17:

        36130|
        36131|   wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
             |                 ^
        36132|

       … while calling 'callPackageWith'

         at /home/kevincox/.cache/nixpkgs-review/pr-245562/nixpkgs/lib/customisation.nix:122:35:

          121|   */
          122|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          123|     let

       error: evaluation aborted with the following error message: 'Function called without required argument "fx_cast_bridge" at /home/kevincox/.cache/nixpkgs-review/pr-245562/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix:10, did you mean "fx-cast-bridge"?'
https://github.com/NixOS/nixpkgs/pull/245562 failed to build
```
