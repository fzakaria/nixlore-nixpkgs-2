From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Sun, 26 Jun 2022 06:06:46 +0000
Message-ID: <173702.c1166425516@nixpkgs.nixlore.dev>
In-Reply-To: <173702@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#issuecomment-1166425516
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an eval error?

```
% nix-review pr 173702
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/173702/head:refs/nixpkgs-review/1
remote: Enumerating objects: 37310, done.
remote: Counting objects: 100% (11221/11221), done.
remote: Compressing objects: 100% (37/37), done.
remote: Total 37310 (delta 11196), reused 11188 (delta 11184), pack-reused 26089
Receiving objects: 100% (37310/37310), 59.45 MiB | 24.67 MiB/s, done.
Resolving deltas: 100% (25850/25850), completed with 2706 local objects.
From https://github.com/NixOS/nixpkgs
   7f5523d1333..6905fbbcef2  staging               -> refs/nixpkgs-review/0
 + 90e3c08600e...9d09650cef6 refs/pull/173702/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/joerg/.cache/nixpkgs-review/pr-173702/nixpkgs 6905fbbcef2f0b123d55a73de83bc4d594c41834
Preparing worktree (detached HEAD 6905fbbcef2)
Updating files: 100% (30856/30856), done.
HEAD is now at 6905fbbcef2 Merge staging-next into staging
$ git merge --no-commit --no-ff 9d09650cef6cf183500d3e4c8ae0356fa0e878e4
Auto-merging pkgs/development/go-modules/generic/default.nix
Auto-merging pkgs/development/tools/delve/default.nix
Auto-merging pkgs/tools/system/skeema/default.nix
Automatic merge went well; stopped before committing as requested
error: Function called without required argument "testVersion" at /home/joerg/.cache/nixpkgs-review/pr-173702/nixpkgs/pkgs/development/tools/jira-cli-go/default.nix:1
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/p8yz74kbcp1nprrcmxkd2qaczr7givwn-nixpkgs-review-2.7.0/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpdj2jfqm8; }) failed to run, /tmp/tmpdj2jfqm8 was stored inspection
https://github.com/NixOS/nixpkgs/pull/173702 failed to build
$ git worktree prune
nix-review pr 173702  15,41s user 7,21s system 42% cpu 53,838 total
```

@ofborg eval
