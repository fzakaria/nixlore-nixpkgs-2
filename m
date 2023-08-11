From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Fri, 11 Aug 2023 23:00:54 +0000
Message-ID: <248581.c1675496765@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1675496765
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package built:
veilid

Result of `nixpkgs-review pr 248581` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- veilid

---

builds and runs for me on linux only right now. on aarch64-darwin, I get a seemingly unrelated build error in the cryptomator package. I have no idea how that is even relevant for this package though. (tagging the maintainer @bachp for any idea?)

command: `nix run nixpkgs#nixpkgs-review -- pr --print-result 248581`

  output:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/248581/head:refs/nixpkgs-review/1
remote: Enumerating objects: 148, done.
remote: Counting objects: 100% (148/148), done.
remote: Compressing objects: 100% (82/82), done.
remote: Total 148 (delta 7), reused 137 (delta 5), pack-reused 0
Receiving objects: 100% (148/148), 103.81 KiB | 1.76 MiB/s, done.
Resolving deltas: 100% (7/7), completed with 3 local objects.
From https://github.com/NixOS/nixpkgs
   b5b75d14146..3d1703e5767  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs 3d1703e5767fd0612e66e7e39b15670b3e983869
Preparing worktree (detached HEAD 3d1703e5767)
Updating files: 100% (36615/36615), done.
HEAD is now at 3d1703e5767 treewide: add matthiasbeyer to a bunch of packages (#248566)
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/pkgs/top-level/all-packages.nix:27557:17:

        27556|
        27557|   cryptomator = callPackage ../tools/security/cryptomator {
             |                 ^
        27558|     jdk = jdk20.override { enableJavaFX = true; };

       … while calling 'callPackageWith'

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:122:35:

          121|   */
          122|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          123|     let

       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:173:34:

          172|
          173|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |                                  ^
          174|

       … while calling 'makeOverridable'

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:72:24:

           71|   */
           72|   makeOverridable = f: origArgs:
             |                        ^
           73|     let

       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:74:16:

           73|     let
           74|       result = f origArgs;
             |                ^
           75|

       … while calling anonymous lambda

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/pkgs/tools/security/cryptomator/default.nix:1:1:

            1| { lib, fetchFromGitHub
             | ^
            2| , autoPatchelfHook

       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:82:32:

           81|       # Re-call the function but with different arguments
           82|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                ^
           83|       # Change the result of the function call by applying g to it

       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:82:41:

           81|       # Re-call the function but with different arguments
           82|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                         ^
           83|       # Change the result of the function call by applying g to it

       … while calling 'makeOverridable'

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:72:24:

           71|   */
           72|   makeOverridable = f: origArgs:
             |                        ^
           73|     let

       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:74:16:

           73|     let
           74|       result = f origArgs;
             |                ^
           75|

       … while calling anonymous lambda

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/pkgs/development/tools/build-managers/apache-maven/default.nix:1:1:

            1| { lib
             | ^
            2| , stdenvNoCC

       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:82:32:

           81|       # Re-call the function but with different arguments
           82|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                ^
           83|       # Change the result of the function call by applying g to it

       … from call site

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:82:41:

           81|       # Re-call the function but with different arguments
           82|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                         ^
           83|       # Change the result of the function call by applying g to it

       … while calling 'makeOverridable'

         at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/lib/customisation.nix:72:24:

           71|   */
           72|   makeOverridable = f: origArgs:
             |                        ^
           73|     let

       error: function 'anonymous lambda' called with unexpected argument 'enableJavaFX'

       at /Users/evanrichter/.cache/nixpkgs-review/pr-248581-5/nixpkgs/pkgs/development/compilers/openjdk/darwin/20.nix:1:1:

            1| { lib, stdenv, fetchurl, unzip, setJavaClassPath }:
             | ^
            2| let
https://github.com/NixOS/nixpkgs/pull/248581 failed to build
$ git worktree prune
```
seems like `enableJavaFX` isn't a valid override for jdk20? but it looks right to me...
