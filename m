From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (vscodium|vscode): add automated aarch64-linux support
Date: Mon, 23 Nov 2020 00:07:26 +0000
Message-ID: <100641.c731870612@nixpkgs.nixlore.dev>
In-Reply-To: <100641@nixpkgs.nixlore.dev>
References: <100641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100641#issuecomment-731870612
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

[colemickens@aarch64:~/nixpkgs]$ nixpkgs-review pr 100641
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/100641/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Total 7 (delta 6), reused 7 (delta 6), pack-reused 0
Unpacking objects: 100% (7/7), 1.32 KiB | 338.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 22aae49f10a...8fbc86e9b3f refs/pull/100641/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/colemickens/.cache/nixpkgs-review/pr-100641-1/nixpkgs e80b5cdf7a28f55a600643eeb58696c0727d833d
Preparing worktree (detached HEAD e80b5cdf7a2)
Updating files: 100% (23271/23271), done.
HEAD is now at e80b5cdf7a2 Merge pull request #104618 from sevenfourk/patch-3
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/pr-100641-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 8fbc86e9b3ff5e5a08a6ef85c04483b4fa054492
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/pr-100641-1/nixpkgs -qaP --xml --out-path --show-trace --meta
3 packages added:
vscode (init at 1.51.1) vscode-with-extensions (init at 1.51.1) vscodium (init at 1.51.1)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/colemickens/.cache/nixpkgs-review/pr-100641-1/build.nix
[4 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/100641
3 packages built:
vscode vscode-with-extensions vscodium

[0.0 MiB DL]
$ nix-shell /home/colemickens/.cache/nixpkgs-review/pr-100641-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-100641-1]$ exit
exit
$ git worktree prune

[colemickens@aarch64:~/nixpkgs]$ 
```
