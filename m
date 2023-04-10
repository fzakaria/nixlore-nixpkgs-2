From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Mon, 10 Apr 2023 18:40:31 +0000
Message-ID: <225220.c1502165129@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1502165129
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well yes, it needs a revert of [e269122](https://github.com/NixOS/nixpkgs/commit/e2691227cdc424c643511d40fd6234acdf77372e).

i did
```
git rebase --onto staging HEAD~4 --interactive
```
then added `exec git revert e269122` at the top, exited, then got the following
```
$ git rebase --onto staging HEAD~4 --interactive
Executing: git revert e269122
Auto-merging pkgs/top-level/all-packages.nix
[detached HEAD a8c95cf146b] Revert "julia{18,19,}: fix build by a temporary hack"
 3 files changed, 4 insertions(+), 22 deletions(-)
The previous cherry-pick is now empty, possibly due to conflict resolution.
If you wish to commit it anyway, use:

    git commit --allow-empty

Otherwise, please use 'git rebase --skip'
interactive rebase in progress; onto da9d5848454
Last commands done (2 commands done):
   exec git revert e269122
   pick e64a751c475 python3Packages.scikit-learn: hack-fix missing libstdc++
Next commands to do (3 remaining commands):
   pick 3d904285202 Revert "python3Packages.scikit-learn: hack-fix missing libstdc++"
   pick 68ed28c77d6 gcc: never disableBootstrap for gfortran
  (use "git rebase --edit-todo" to view and edit)
You are currently rebasing branch 'pr/gfortran/do-not-disable-bootstrap' on 'da9d5848454'.
  (all conflicts fixed: run "git rebase --continue")
```
then ran `git rebase --continue`

and i think it worked
```
$ git log staging...HEAD
commit 613e199c0d05457114dab4a2925032dae27a1578 (HEAD -> pr/gfortran/do-not-disable-bootstrap)
Author: Adam Joseph <adam@westernsemico.com>
Date:   Fri Apr 7 21:44:28 2023 -0700

    cc-wrapper: deunify clang/gcc treatment of -isystem

    In https://github.com/NixOS/nixpkgs/pull/209870 I tried to unify the
    treatment of clang and gcc in cc-wrapper as much as possible.
    However it appears that I went too far.

    Clang requires -isystem flags in order to be able to find gcc's
    libstdc++.  Gcc does not need these flags.  If they are added,
    gfortran will get confused:

      https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500550903

    This commit deunifies the chunk of code that adds the -isystem
    flags, and explains why this chunk applies only to clang.

commit ba3792975a42f75a54c27a1c8bb9c2f57decf270
Author: Adam Joseph <adam@westernsemico.com>
Date:   Fri Apr 7 13:50:35 2023 -0700

    gcc: never disableBootstrap for gfortran

    As suggested by @trofi here:

      https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500635687

    This should fix failures among packages which use gfortran:

      https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500550903
      https://hydra.nixos.org/build/215195834

commit a83e1a0d194fb88931ba037c74e97e75c1014c93
Author: Adam Joseph <adam@westernsemico.com>
Date:   Sat Apr 8 12:30:33 2023 -0700

    Revert "python3Packages.scikit-learn: hack-fix missing libstdc++"

    This reverts commit 46f29d4bd6305a9f7c743d3f9022a8d5f6d3cb12.

commit a8c95cf146bc927b73904778d88863ee9a420e50
Author: Artturin <Artturin@artturin.com>
Date:   Mon Apr 10 21:37:31 2023 +0300

    Revert "julia{18,19,}: fix build by a temporary hack"

    This reverts commit e2691227cdc424c643511d40fd6234acdf77372e.
```
