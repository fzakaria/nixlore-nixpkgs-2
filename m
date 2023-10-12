From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: fix missing assets
Date: Thu, 12 Oct 2023 16:40:24 +0000
Message-ID: <260712.c1759978731@nixpkgs.nixlore.dev>
In-Reply-To: <260712@nixpkgs.nixlore.dev>
References: <260712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260712#issuecomment-1759978731
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this! I've tried to test it with nixpkgs-review, but it fails with a merge conflict in an unrelated file. Not sure if I did something wrong or it needs a rebase 

```
$ nixpkgs-review pr 260712
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/260712/head:refs/nixpkgs-review/1
From github.com:NixOS/nixpkgs
   bedb124937e..66aba40782f  master     -> refs/nixpkgs-review/0
$ git worktree add /home/vscode/.cache/nixpkgs-review/pr-260712-2/nixpkgs 66aba40782f1c071bebd25a9308bbfa81fa1cba2
Preparing worktree (detached HEAD 66aba40782f)
Updating files: 100% (37552/37552), done.
HEAD is now at 66aba40782f Merge pull request #257145 from bachp/cryptomator-1.10.1
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/vscode/.cache/nixpkgs-review/pr-260712-2/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff e2e3f9d95165677c549b51eb74420de450647c16
Auto-merging pkgs/development/python-modules/hahomematic/default.nix
CONFLICT (content): Merge conflict in pkgs/development/python-modules/hahomematic/default.nix
Auto-merging pkgs/development/tools/electron/binary/default.nix
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge failed; fix conflicts and then commit the result.
https://github.com/NixOS/nixpkgs/pull/260712 failed to build
```
