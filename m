From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlive: 2.5.12 -> 2.5.13
Date: Fri, 23 Dec 2022 21:22:45 +0000
Message-ID: <207383.c1364343627@nixpkgs.nixlore.dev>
In-Reply-To: <207383@nixpkgs.nixlore.dev>
References: <207383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207383#issuecomment-1364343627
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
```
nixpkgs-review pr 207383
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/207383/head:refs/nixpkgs-review/1
remote: Enumerating objects: 39, done.
remote: Counting objects: 100% (31/31), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 39 (delta 25), reused 27 (delta 24), pack-reused 8
Unpacking objects: 100% (39/39), 13.01 KiB | 555.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   cb8e7a05f25..15052bfcf74  master                -> refs/nixpkgs-review/0
 + 753792f06f8...937a8e35d32 refs/pull/207383/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-207383/nixpkgs 15052bfcf74f95b1a2e9c5a055ecbe413d5b4c2e
Preparing worktree (detached HEAD 15052bfcf74)
Updating files: 100% (32966/32966), done.
HEAD is now at 15052bfcf74 Merge pull request #207446 from r-ryantm/auto-update/eksctl
$ git merge --no-commit --no-ff 937a8e35d3267dffd8600364503de836d5a8b29a
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bart/.cache/nixpkgs-review/pr-207383/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/207383

1 package marked as broken and skipped:
darwin.builder

1 package built:
faustlive

$ /nix/store/sy0r0aik8rgj91wgp1cwskhpdmj80l3v-nix-2.12.0/bin/nix-shell /home/bart/.cache/nixpkgs-review/pr-207383/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-207383]$ ./
logs/    nixpkgs/ results/

[nix-shell:~/.cache/nixpkgs-review/pr-207383]$ ./results/faustlive/
bin/   share/

[nix-shell:~/.cache/nixpkgs-review/pr-207383]$ ./results/faustlive/bin/
FaustLive*                   .FaustLive-wrapped*          ..FaustLive-wrapped-wrapped*

[nix-shell:~/.cache/nixpkgs-review/pr-207383]$ ./results/faustlive/bin/FaustLive
fAudioArchitecture number of items = 1
AudioCreator::indexChanged 0
Index = 0 || Size = 4 || Session =
Index = 0 || Size = 4 || Session =
Index = 0 || Size = 4 || Session =
Index = 0 || Size = 4 || Session =
Utilities... Search for IP
HOST = 192.168.178.164 at pos = -1
Server started = 0x22fd1c0
.FaustLive-wrapped: tpp.c:85: __pthread_tpp_change_priority: Assertion `new_prio == -1 || (new_prio >= fifo_min_prio && new_prio <= fifo_max_prio)' failed.
Aborted (core dumped)

```
