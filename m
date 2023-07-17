From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 4d-minesweeper: init at 2.0
Date: Mon, 17 Jul 2023 21:46:35 +0000
Message-ID: <244054.c1638930474@nixpkgs.nixlore.dev>
In-Reply-To: <244054@nixpkgs.nixlore.dev>
References: <244054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244054#issuecomment-1638930474
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails with:
```
error:
       … from call site

         at /home/janik/.cache/nixpkgs-review/pr-244054/nixpkgs/pkgs/top-level/all-packages.nix:36663:21:

        36662|
        36663|   _4d-minesweeper = callPackage ../games/4d-minesweeper { };
             |                     ^
        36664|

       … while calling 'callPackageWith'

         at /home/janik/.cache/nixpkgs-review/pr-244054/nixpkgs/lib/customisation.nix:122:35:

          121|   */
          122|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          123|     let

       error: evaluation aborted with the following error message: 'Function called without required argument "alsaLib" at /home/janik/.cache/nixpkgs-review/pr-244054/nixpkgs/pkgs/games/4d-minesweeper/default.nix:7, did you mean "alsa-lib"?'
https://github.com/NixOS/nixpkgs/pull/244054 failed to build
```
you probably have to change the alsa-lib buildInput
