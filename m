From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Sun, 26 Dec 2021 07:54:58 +0000
Message-ID: <136762.c1001119449@nixpkgs.nixlore.dev>
In-Reply-To: <136762@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#issuecomment-1001119449
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[alice@applePrincess:~/work/nixpkgs]$ nixpkgs-review pr 136762
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/136762/head:refs/nixpkgs-review/1
remote: Enumerating objects: 9, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 9 (delta 0), reused 5 (delta 0), pack-reused 2
Unpacking objects: 100% (9/9), 235.34 KiB | 1.49 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   f016dd04c7f..fedde5d24f4  master                -> refs/nixpkgs-review/0
 + fd4322555ae...f6e7906f2fe refs/pull/136762/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs fedde5d24f4e749a62d3bebcb86e0bb71ce92c64
Preparing worktree (detached HEAD fedde5d24f4)
Updating files: 100% (29391/29391), done.
HEAD is now at fedde5d24f4 woeusb-ng: init at 0.2.10
$ nix-env --option system x86_64-linux -f /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff f6e7906f2fe7991cd88661b87176f71b4b30e897
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs -qaP --xml --out-path --show-trace --meta
error: anonymous function at /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs/pkgs/applications/audio/CHOWTapeModel/default.nix:1:1 called without required argument 'epoxy'

       at /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /home/alice/.cache/nixpkgs-review/pr-136762/nixpkgs/pkgs/top-level/all-packages.nix:24611:19:

        24610|
        24611|   CHOWTapeModel = callPackage ../applications/audio/CHOWTapeModel { };
             |                   ^
        24612|
https://github.com/NixOS/nixpkgs/pull/136762 failed to build
$ git worktree prune
```

I got this. 
Also just to meniton Takes over #143258 to not to forget to close when this pr is merged
