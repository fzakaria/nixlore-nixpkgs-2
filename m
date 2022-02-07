From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: fix linux url and updater
Date: Mon, 07 Feb 2022 16:31:00 +0000
Message-ID: <158477.c1031666345@nixpkgs.nixlore.dev>
In-Reply-To: <158477@nixpkgs.nixlore.dev>
References: <158477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158477#issuecomment-1031666345
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben did you run this from aarch64?

```console
nixpkgs-review pr 158477                                                 nixpkgs-review
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/158477/head:refs/nixpkgs-review/1
remote: Enumerating objects: 42, done.
remote: Counting objects: 100% (37/37), done.
remote: Compressing objects: 100% (22/22), done.
remote: Total 42 (delta 19), reused 20 (delta 15), pack-reused 5
Unpacking objects: 100% (42/42), 346.68 KiB | 1.65 MiB/s, done.
From github.com:NixOS/nixpkgs
   090f0937fbd..21e7625d685  master                -> refs/nixpkgs-review/0
 + 2696838c7ea...87ef1e84fd0 refs/pull/158477/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/hlodversigurdsson/.cache/nixpkgs-review/pr-158477/nixpkgs 21e7625d6854a95d1ecb4e463a7f1e52513ad7b4
Preparing worktree (detached HEAD 21e7625d685)
Updating files: 100% (29458/29458), done.
HEAD is now at 21e7625d685 bloomrpc: init at 1.5.3 (#120292)
$ nix-env --option system aarch64-darwin -f /Users/hlodversigurdsson/.cache/nixpkgs-review/pr-158477/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 87ef1e84fd0b75a6e1c7dcab0fed06cb08d6f34c
Automatic merge went well; stopped before committing as requested
$ nix-env --option system aarch64-darwin -f /Users/hlodversigurdsson/.cache/nixpkgs-review/pr-158477/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
slack (4.22.0 → 4.23.0)

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/hlodversigurdsson/.cache/nixpkgs-review/pr-158477/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/158477

1 package built:
slack
```
