From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-resurrect: init at 1.4.3
Date: Tue, 22 Sep 2020 09:55:32 +0000
Message-ID: <97480.c696622304@nixpkgs.nixlore.dev>
In-Reply-To: <97480@nixpkgs.nixlore.dev>
References: <97480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97480#issuecomment-696622304
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build this, but didn't get any binaries, afaik:
```
nixpkgs-review pr 97480
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/97480/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Total 7 (delta 5), reused 7 (delta 5), pack-reused 0
Unpacking objects: 100% (7/7), 1018 bytes | 127.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   83162ab3b97..23370afcedc  master     -> refs/nixpkgs-review/0
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-97480-1/nixpkgs 23370afcedc46f63ea0dc7328bcb1f40d78887bf
Preparing worktree (detached HEAD 23370afcedc)
Updating files: 100% (22750/22750), done.
HEAD is now at 23370afcedc curlie: 1.3.1 -> 1.5.4
$ nix-env -f /home/bart/.cache/nixpkgs-review/pr-97480-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 34c180c16785698e7add57a7b6197f99bea9c8f8
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/bart/.cache/nixpkgs-review/pr-97480-1/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing changed
https://github.com/NixOS/nixpkgs/pull/97480
$ nix-shell /home/bart/.cache/nixpkgs-review/pr-97480-1/shell.nix
```

```
i3-resurrect save
i3-resurrect: command not found
```

Am I doing something wrong?
