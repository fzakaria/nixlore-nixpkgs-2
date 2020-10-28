From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdlib: 1.6.0 -> 1.6.9
Date: Wed, 28 Oct 2020 17:01:08 +0000
Message-ID: <101948.c718074190@nixpkgs.nixlore.dev>
In-Reply-To: <101948@nixpkgs.nixlore.dev>
References: <101948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101948#issuecomment-718074190
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nix-review --run 'nix-review pr 101948'` succeeded:
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/101948/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + a0140addeb1...8eeaad9129e refs/pull/101948/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /root/.cache/nixpkgs-review/pr-101948-3/nixpkgs 2b06415ca1854e1f8993a7a4e760ef88e1c98a7b
Preparing worktree (detached HEAD 2b06415ca18)
Updating files: 100% (23066/23066), done.
HEAD is now at 2b06415ca18 Merge pull request #101370 from m1cr0man/ssl-test-certs
$ nix-env -f /root/.cache/nixpkgs-review/pr-101948-3/nixpkgs -qaP --xml --out-path --show-trac
e$ git merge --no-commit 8eeaad9129e265d36c7879765865793e66eee9a0
Automatic merge went well; stopped before committing as requested
$ nix-env -f /root/.cache/nixpkgs-review/pr-101948-3/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
tdlib (1.6.0 → 1.6.9)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /root/.cache/nixpkgs-review/pr-101948-3/build.nix
https://github.com/NixOS/nixpkgs/pull/101948
1 package built:
tdlib

$ nix-shell /root/.cache/nixpkgs-review/pr-101948-3/shell.nix
```
