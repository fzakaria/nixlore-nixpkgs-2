From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud26: init at 26.0.0beta1
Date: Fri, 27 Jan 2023 15:20:23 +0000
Message-ID: <212912.c1406648247@nixpkgs.nixlore.dev>
In-Reply-To: <212912@nixpkgs.nixlore.dev>
References: <212912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212912#issuecomment-1406648247
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail to run for me :(
```
~/p/nixpkgs (master) [1]> nixpkgs-review pr 212912 -p nixosTests.nextcloud
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/212912/head:refs/nixpkgs-review/1
$ git worktree add /home/onny/.cache/nixpkgs-review/pr-212912-4/nixpkgs 6173948c03942a3eaff2e18c7375f4f79c3b1739
Preparing worktree (detached HEAD 6173948c039)
Updating files: 100% (33420/33420), done.
HEAD is now at 6173948c039 Merge pull request #212969 from r-ryantm/auto-update/python310Packages.google-cloud-language
$ git merge --no-commit --no-ff c71e752e7baaad90a1447426741a113b27a2219d
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
error: cannot coerce a set to a string

       at /nix/store/0zipgmy333i0x71xgriaa5ajz11waf1s-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix:16:27:

           15|       else
           16|         builtins.tryEval "${pkg}";
             |                           ^
           17|   in rec {
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/0zipgmy333i0x71xgriaa5ajz11waf1s-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpwrgmy9qp; }) failed to run, /tmp/tmpwrgmy9qp was stored inspection
https://github.com/NixOS/nixpkgs/pull/212912 failed to build
```
