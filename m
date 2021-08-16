From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-git: fix strict eval
Date: Mon, 16 Aug 2021 02:51:51 +0000
Message-ID: <134281.c899176697@nixpkgs.nixlore.dev>
In-Reply-To: <134281@nixpkgs.nixlore.dev>
References: <134281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134281#issuecomment-899176697
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build with nixpkgs-review with the following
```
error: anonymous function at /Users/raphael/.cache/nixpkgs-review/pr-134281-1/nixpkgs/pkgs/games/oh-my-git/default.nix:1:1 called without required argument 'libudev'

       at /Users/raphael/.cache/nixpkgs-review/pr-134281-1/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /Users/raphael/.cache/nixpkgs-review/pr-134281-1/nixpkgs/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /Users/raphael/.cache/nixpkgs-review/pr-134281-1/nixpkgs/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /Users/raphael/.cache/nixpkgs-review/pr-134281-1/nixpkgs/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /Users/raphael/.cache/nixpkgs-review/pr-134281-1/nixpkgs/pkgs/top-level/all-packages.nix:3072:15:

         3071|
         3072|   oh-my-git = callPackage ../games/oh-my-git { };
             |               ^
         3073|
https://github.com/NixOS/nixpkgs/pull/134281 failed to build
```

I'm checking where this could come from.
