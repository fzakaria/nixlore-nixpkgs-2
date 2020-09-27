From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK31: 3.1.3 -> 3.1.4 + python3Packages.wxpython_4_1: init at 4.1.0
Date: Sun, 27 Sep 2020 17:04:19 +0000
Message-ID: <98951.c699660873@nixpkgs.nixlore.dev>
In-Reply-To: <98951@nixpkgs.nixlore.dev>
References: <98951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98951#issuecomment-699660873
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pwsafe failed to compile with wxWidget 3.1.4:

```
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 98951"                                                                                             
these paths will be fetched (0.04 MiB download, 0.15 MiB unpacked):
  /nix/store/8q0fbh6cg79bca0gmlhv8s9xv0zzv10b-nixpkgs-review-2.4.0
copying path '/nix/store/8q0fbh6cg79bca0gmlhv8s9xv0zzv10b-nixpkgs-review-2.4.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/98951/head:refs/nixpkgs-review/1
remote: Enumerating objects: 201, done.
remote: Counting objects: 100% (201/201), done.
remote: Compressing objects: 100% (13/13), done.
remote: Total 312 (delta 194), reused 188 (delta 188), pack-reused 111
Receiving objects: 100% (312/312), 252.07 KiB | 13.27 MiB/s, done.
Resolving deltas: 100% (219/219), completed with 123 local objects.
From https://github.com/NixOS/nixpkgs
   2b575c5f1f2..495895c34e2  master               -> refs/nixpkgs-review/0
 + 801715d822a...e6badde3776 refs/pull/98951/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-98951/nixpkgs 495895c34e280322c30d2620c05ca4c3e180e89a
Preparing worktree (detached HEAD 495895c34e2)
HEAD is now at 495895c34e2 Merge pull request #98928 from thall/master
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-98951/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit e6badde3776aaff76ab19040634b0f97d6330bc7
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-98951/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python37Packages.wxPython_4_1 (init at 4.1.0) python38Packages.wxPython_4_1 (init at 4.1.0)

16 packages updated:
cubicsdr diff-pdf freqtweak-unstable grandorgue kicad-unstable kicad-unstable-small prusa-slicer prusa-slicer pwsafe saga super-slicer treesheets wxFormBuilder-unstable wxHexEditor wxGTK31-gtk3 (3.1.3 → 3.1.4) wxGTK31 (3.1.3 → 3.1.4)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-98951/build.nix
builder for '/nix/store/0lgmghb522lp3fqz89zwmms2yj7gg7w2-pwsafe-3.52.0.drv' failed with exit code 2; last 10 log lines:
  /build/source/src/ui/wxWidgets/PasswordSafeSearch.cpp:129:41: error: 'class wxSearchCtrl' has no member named 'IsModified'
    129 |   if (m_criteria->IsDirty() || txtCtrl->IsModified() || m_searchPointer.IsEmpty()) {
        |                                         ^~~~~~~~~~
  /build/source/src/ui/wxWidgets/PasswordSafeSearch.cpp:152:14: error: 'class wxSearchCtrl' has no member named 'SetModified'
    152 |     txtCtrl->SetModified(false);
        |              ^~~~~~~~~~~
  make[2]: *** [CMakeFiles/pwsafe.dir/build.make:134: CMakeFiles/pwsafe.dir/src/ui/wxWidgets/PasswordSafeSearch.cpp.o] Error 1
  make[2]: *** Waiting for unfinished jobs....
  make[1]: *** [CMakeFiles/Makefile2:253: CMakeFiles/pwsafe.dir/all] Error 2
  make: *** [Makefile:182: all] Error 2
cannot build derivation '/nix/store/5f0liffxrqrd35vvnc7yyfnzyswk351a-env.drv': 1 dependencies couldn't be built
[38 built (1 failed), 147 copied (1813.7 MiB), 415.4 MiB DL]
error: build of '/nix/store/5f0liffxrqrd35vvnc7yyfnzyswk351a-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/98951
1 package failed to build:
pwsafe

16 packages built:
cubicsdr diff-pdf freqtweak grandorgue kicad-unstable kicad-unstable-small prusa-slicer python37Packages.wxPython_4_1 python38Packages.wxPython_4_1 saga super-slicer treesheets wxGTK31 wxGTK31-gtk3 wxformbuilder wxhexeditor

$ nix-shell /home/thiago/.cache/nixpkgs-review/pr-98951/shell.nix
```
