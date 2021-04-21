From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 21 Apr 2021 17:43:44 +0000
Message-ID: <120084.c824241522@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#issuecomment-824241522
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon are you building on `x86_64-linux`? This is my output:
```
mihai@kiiro ~code/git/nixpkgs % nixpkgs-review pr 120084                                                                                                                       (master)nixpkgs
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/120084/head:refs/nixpkgs-review/1
$ git worktree add /home/mihai/.cache/nixpkgs-review/pr-120084-2/nixpkgs b14062b75c4e8ef4dd4110282f7105be87f681d7
Preparing worktree (detached HEAD b14062b75c4)
Updating files: 100% (25504/25504), done.
HEAD is now at b14062b75c4 zfsUnstable: 2.0.4 -> 2.1.0-rc3
$ git merge --no-commit 0924d47a04689b2d061e8cef02ff2fc4c0037eb4
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/mihai/.cache/nixpkgs-review/pr-120084-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/120084

1 package built:
hunter
```
