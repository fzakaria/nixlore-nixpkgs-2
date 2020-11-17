From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.2.6 -> 1.2.8
Date: Tue, 17 Nov 2020 17:28:45 +0000
Message-ID: <104012.r532616320@nixpkgs.nixlore.dev>
In-Reply-To: <104012@nixpkgs.nixlore.dev>
References: <104012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104012#pullrequestreview-532616320
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

```
~/src/github.com/nixos/nixpkgs [master|✔] 
12:27 $ nixpkgs-review pr 104012
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/104012/head:refs/nixpkgs-review/1
remote: Enumerating objects: 4, done.
remote: Counting objects: 100% (4/4), done.
remote: Total 6 (delta 4), reused 4 (delta 4), pack-reused 2
Unpacking objects: 100% (6/6), 1.02 KiB | 173.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   08e6c4d0017..2497a55f5f0  master                -> refs/nixpkgs-review/0
 + 62d6a76324c...168f36153b1 refs/pull/104012/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-104012/nixpkgs 2497a55f5f064ee47c63327a425ee8326707a752
Preparing worktree (detached HEAD 2497a55f5f0)
HEAD is now at 2497a55f5f0 Merge pull request #101855 from mweinelt/batman-adv
$ git merge --no-commit 168f36153b1e89ff9482398f37ba23825da9bf3e
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-104012/build.nix
[4 built, 31 copied (25.1 MiB), 6.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/104012
1 package built:
tailscale

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-104012/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-104012]$ ./results/tailscale/bin/tailscale version
1.2.8
  tailscale commit: 37adb62a35d818f4af638924d3fc1526bdeaf215
  go version: go1.15.5
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
