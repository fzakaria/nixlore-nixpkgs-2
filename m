From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK31: 3.1.3 -> 3.1.4 + python3Packages.wxpython_4_1: init at 4.1.0
Date: Sun, 04 Oct 2020 22:53:05 +0000
Message-ID: <98951.c703327317@nixpkgs.nixlore.dev>
In-Reply-To: <98951@nixpkgs.nixlore.dev>
References: <98951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98951#issuecomment-703327317
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I've just committed the change to make Pwsafe use wxGTK30 in this PR.  It's building all packages that depend on wxGTK31 correctly:

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 98951"
these paths will be fetched (0.04 MiB download, 0.15 MiB unpacked):
  /nix/store/8q0fbh6cg79bca0gmlhv8s9xv0zzv10b-nixpkgs-review-2.4.0
copying path '/nix/store/8q0fbh6cg79bca0gmlhv8s9xv0zzv10b-nixpkgs-review-2.4.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/98951/head:refs/nixpkgs-review/1
remote: Enumerating objects: 2008, done.
remote: Counting objects: 100% (2008/2008), done.
remote: Compressing objects: 100% (12/12), done.
remote: Total 3875 (delta 2000), reused 1996 (delta 1996), pack-reused 1867
Receiving objects: 100% (3875/3875), 3.18 MiB | 5.32 MiB/s, done.
Resolving deltas: 100% (2750/2750), completed with 751 local objects.
From https://github.com/NixOS/nixpkgs
   495895c34e2..e782471d2b8  master               -> refs/nixpkgs-review/0
 + e6badde3776...51c14f8079b refs/pull/98951/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-98951-1/nixpkgs e782471d2b8f6a77de0189a9a99639176e12fff1
Preparing worktree (detached HEAD e782471d2b8)
Updating files: 100% (22843/22843), done.
HEAD is now at e782471d2b8 cheesecutter: unstable-2019-12-06 -> unstable-2020-04-03
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-98951-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 51c14f8079b1addd2bd693191f62acf29b2e40cb
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-98951-1/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python37Packages.wxPython_4_1 (init at 4.1.0) python38Packages.wxPython_4_1 (init at 4.1.0)

16 packages updated:
cubicsdr diff-pdf freqtweak-unstable grandorgue kicad-unstable kicad-unstable-small prusa-slicer prusa-slicer pwsafe saga super-slicer treesheets wxFormBuilder-unstable wxHexEditor wxGTK31-gtk3 (3.1.3 → 3.1.4) wxGTK31 (3.1.3 → 3.1.4)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-98951-1/build.nix
[19 built, 80 copied (1469.7 MiB), 336.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/98951
17 packages built:
cubicsdr diff-pdf freqtweak grandorgue kicad-unstable kicad-unstable-small prusa-slicer pwsafe python37Packages.wxPython_4_1 python38Packages.wxPython_4_1 saga super-slicer treesheets wxGTK31 wxGTK31-gtk3 wxformbuilder wxhexeditor

[0.0 MiB DL]
$ nix-shell /home/thiago/.cache/nixpkgs-review/pr-98951-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-98951-1]$
```
