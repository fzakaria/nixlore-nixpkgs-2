From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] python3Packages.notebook: disable networking tests on darwin
Date: Fri, 03 Dec 2021 20:23:49 +0000
Message-ID: <148507.c985804600@nixpkgs.nixlore.dev>
In-Reply-To: <148507@nixpkgs.nixlore.dev>
References: <148507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148507#issuecomment-985804600
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the following error running `nixpkgs-review` on aarch64-darwin:
```
[nix-shell:~/dev/nixpkgs]$ nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/148507
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/148507/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1136, done.
remote: Counting objects: 100% (652/652), done.
remote: Compressing objects: 100% (18/18), done.
remote: Total 1136 (delta 639), reused 642 (delta 634), pack-reused 484
Receiving objects: 100% (1136/1136), 1.02 MiB | 1.66 MiB/s, done.
Resolving deltas: 100% (792/792), completed with 265 local objects.
From https://github.com/NixOS/nixpkgs
   99efa507e20..7a75191093d  master                -> refs/nixpkgs-review/0
   c192da17cc4..4ac472338e3  refs/pull/148507/head -> refs/nixpkgs-review/1
$ git worktree add /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs 7a75191093dc6b3c7fd8f3e3fe455c97c5ee5fb8
Preparing worktree (detached HEAD 7a75191093d)
Updating files: 100% (29086/29086), done.
HEAD is now at 7a75191093d Merge pull request #148484 from chuangzhu/image-roll
$ nix-env --option system aarch64-darwin -f /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 4ac472338e374fa969f37b8a93b1e3dc8dd8e2ae
Automatic merge went well; stopped before committing as requested
$ nix-env --option system aarch64-darwin -f /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs -qaP --xml --out-path --show-trace --meta
error: syntax error, unexpected '=', expecting ';'

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/pkgs/development/python-modules/notebook/default.nix:83:32:

           82|   # Some of the tests use localhost networking.
           83|   __darwinAllowLocalNetworking = true;
             |                                ^
           84|

       … while evaluating 'makeOverridable'

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/pkgs/top-level/python-packages.nix:5247:14:

         5246|
         5247|   notebook = callPackage ../development/python-modules/notebook { };
             |              ^
         5248|

       … while evaluating 'toPythonModule'

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/pkgs/top-level/python-packages.nix:77:20:

           76|   # Convert derivation to a Python module.
           77|   toPythonModule = drv:
             |                    ^
           78|     drv.overrideAttrs( oldAttrs: {

       … from call site

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/pkgs/applications/editors/jupyter/default.nix:14:20:

           13|
           14| with python3.pkgs; toPythonModule (
             |                    ^
           15|   notebook.overridePythonAttrs(oldAttrs: {

       … while evaluating anonymous lambda

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/pkgs/applications/editors/jupyter/default.nix:3:1:

            2|
            3| { python3
             | ^
            4| , jupyter-kernel

       … from call site

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /Users/samuelainsworth/.cache/nixpkgs-review/pr-148507/nixpkgs/pkgs/top-level/all-packages.nix:6710:13:

         6709|
         6710|   jupyter = callPackage ../applications/editors/jupyter { };
             |             ^
         6711|
https://github.com/NixOS/nixpkgs/pull/148507 failed to build
$ git worktree prune

[nix-shell:~/dev/nixpkgs]$
```
