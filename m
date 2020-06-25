From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 7.0.3 -> 7.0.4
Date: Thu, 25 Jun 2020 17:39:55 +0000
Message-ID: <91503.r437717095@nixpkgs.nixlore.dev>
In-Reply-To: <91503@nixpkgs.nixlore.dev>
References: <91503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91503#pullrequestreview-437717095
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
$ nixpkgs-review pr 91503
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/91503/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Total 7 (delta 5), reused 7 (delta 5), pack-reused 0
Unpacking objects: 100% (7/7), 804 bytes | 804.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   06f0a0fc27f..860c5ca4a7a  master               -> refs/nixpkgs-review/0
 + dcd48593e84...cb605536649 refs/pull/91503/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-91503/nixpkgs 860c5ca4a7a7251b0be741ebe91e7dfe4450c780
Preparing worktree (detached HEAD 860c5ca4a7a)
HEAD is now at 860c5ca4a7a Merge pull request #91495 from ckauhaus/secfix-php
$ git merge --no-commit cb605536649739792282663e7a4645361b2bb924
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-91503/build.nix
[5 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/91503
1 package built:
grafana

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-91503/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-91503]$ ./results/grafana/bin/grafana-server -v
Version 7.0.4 (commit: NA, branch: master)

```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
