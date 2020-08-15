From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK31: 3.1.3 -> 3.1.4
Date: Sat, 15 Aug 2020 15:12:05 +0000
Message-ID: <95460.c674409787@nixpkgs.nixlore.dev>
In-Reply-To: <95460@nixpkgs.nixlore.dev>
References: <95460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95460#issuecomment-674409787
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that it's really building wx3.1.4 a package (pwsafe) is failing to build:

```
nix-shell -p nixpkgs-review --run "nixpkgs-review rev 21986a9b3424182406f1e96966fdf3785f0a8538"                                                                    
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 494, done.
remote: Counting objects: 100% (494/494), done.
remote: Compressing objects: 100% (9/9), done.
remote: Total 767 (delta 484), reused 487 (delta 484), pack-reused 273
Receiving objects: 100% (767/767), 459.28 KiB | 1.00 MiB/s, done.
Resolving deltas: 100% (531/531), completed with 225 local objects.
From https://github.com/NixOS/nixpkgs
   ff8e1825ab8..99d379c45c7  master     -> refs/nixpkgs-review/0
$ git worktree add /home/thiago/.cache/nixpkgs-review/rev-21986a9b3424182406f1e96966fdf3785f0a8538/nixpkgs 99d379c45c793c078af4bb5d6c85459f72b1f30b
Preparing worktree (detached HEAD 99d379c45c7)
HEAD is now at 99d379c45c7 Merge pull request #79874 from oxzi/tinycbor-v0.5.3
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-21986a9b3424182406f1e96966fdf3785f0a8538/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 21986a9b3424182406f1e96966fdf3785f0a8538
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-21986a9b3424182406f1e96966fdf3785f0a8538/nixpkgs -qaP --xml --out-path --show-trace --meta
12 packages updated:
cubicsdr diff-pdf grandorgue kicad-unstable kicad-unstable-small prusa-slicer prusa-slicer pwsafe treesheets wxHexEditor wxGTK31 (3.1.3 → 3.1.4) wxGTK31-gtk3 (3.1.3 → 3.1.4)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/rev-21986a9b3424182406f1e96966fdf3785f0a8538/build.nix
builder for '/nix/store/3fsqjnj1d94h9795djhbjv7jsbpv22ms-pwsafe-3.52.0.drv' failed with exit code 2; last 10 log lines:
        |                                        GetLabelText
  /build/source/src/ui/wxWidgets/PasswordSafeSearch.cpp:129:41: error: 'class wxSearchCtrl' has no member named 'IsModified'
    129 |   if (m_criteria->IsDirty() || txtCtrl->IsModified() || m_searchPointer.IsEmpty()) {
        |                                         ^~~~~~~~~~
  /build/source/src/ui/wxWidgets/PasswordSafeSearch.cpp:152:14: error: 'class wxSearchCtrl' has no member named 'SetModified'
    152 |     txtCtrl->SetModified(false);
        |              ^~~~~~~~~~~
  make[2]: *** [CMakeFiles/pwsafe.dir/build.make:134: CMakeFiles/pwsafe.dir/src/ui/wxWidgets/PasswordSafeSearch.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:253: CMakeFiles/pwsafe.dir/all] Error 2
  make: *** [Makefile:182: all] Error 2
cannot build derivation '/nix/store/744dxk025c2i2nsywab8q333fm2ijsvi-env.drv': 1 dependencies couldn't be built
[10 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/744dxk025c2i2nsywab8q333fm2ijsvi-env.drv' failed
1 package failed to build:
pwsafe

10 packages built:
cubicsdr diff-pdf grandorgue kicad-unstable kicad-unstable-small prusa-slicer treesheets wxGTK31 wxGTK31-gtk3 wxhexeditor
```
