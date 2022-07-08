From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibletime: 3.0.2 -> 3.0.3
Date: Fri, 08 Jul 2022 01:54:45 +0000
Message-ID: <180606.c1178450441@nixpkgs.nixlore.dev>
In-Reply-To: <180606@nixpkgs.nixlore.dev>
References: <180606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180606#issuecomment-1178450441
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, @roberth ! 

As a part of my effort of popularizing #119942, I picked this expression. However, when I used it outside `stdenv`, it barfed like that:

```example
error: value is a function while a set was expected

       … while evaluating anonymous lambda

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/pkgs/stdenv/generic/make-derivation.nix:483:3:

          482| in
          483|   fnOrAttrs:
             |   ^
          484|     if builtins.isFunction fnOrAttrs

       … from call site

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/pkgs/development/libraries/qt-5/mkDerivation.nix:17:1:

           16|
           17| mkDerivation (args // args_)
             | ^

       … while evaluating anonymous lambda

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/pkgs/development/libraries/qt-5/mkDerivation.nix:7:1:

            6|
            7| args:
             | ^
            8|

       … from call site

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/pkgs/applications/misc/bibletime/default.nix:20:1:

           19| #stdenv.
           20| mkDerivation (finalAttrs: {
             | ^
           21|   pname = "bibletime";

       … while evaluating anonymous lambda

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/pkgs/applications/misc/bibletime/default.nix:1:1:

            1| { lib
             | ^
            2| #, stdenv

       … from call site

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/lib/customisation.nix:168:34:

          167|
          168|     in if missingArgs == [] then makeOverridable f allArgs else throw error;
             |                                  ^
          169|

       … while evaluating 'callPackageWith'

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/dgr6iwdj4ckw5hmkppnydhplqnr4j1hv-source/pkgs/top-level/all-packages.nix:25796:15:

        25795|
        25796|   bibletime = libsForQt5.callPackage ../applications/misc/bibletime { };
             |               ^
        25797|

```
