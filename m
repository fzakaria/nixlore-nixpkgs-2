From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] root: tweak build flags and wrapping flags for auxiliary programs.
Date: Thu, 27 Jan 2022 23:33:44 +0000
Message-ID: <157069.c1023738923@nixpkgs.nixlore.dev>
In-Reply-To: <157069@nixpkgs.nixlore.dev>
References: <157069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157069#issuecomment-1023738923
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a check with `nixpkgs-review` and they BUILD fine. Both `root` and `rootbrowse` runs fine:

```
❯ nix run "nixpkgs#nixpkgs-review" pr 157069
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/157069/head:refs/nixpkgs-review/1
remote: Enumerating objects: 18, done.
remote: Counting objects: 100% (15/15), done.
remote: Compressing objects: 100% (11/11), done.
remote: Total 18 (delta 7), reused 5 (delta 4), pack-reused 3
Unpacking objects: 100% (18/18), 53.40 KiB | 1.57 MiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/157069/head -> refs/nixpkgs-review/1
$ git worktree add /home/syp/.cache/nixpkgs-review/pr-157069/nixpkgs d9e21f284317f85b3476c0043f4efea87a226c3a
Preparing worktree (detached HEAD d9e21f28431)
Updating files: 100% (29409/29409), done.
HEAD is now at d9e21f28431 smooth: 0.9.8 -> 0.9.9
$ nix-env --option system x86_64-linux -f /home/syp/.cache/nixpkgs-review/pr-157069/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff cfb94d0e276fe4e567b9e5dd7a1e15b69089bf8c
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/syp/.cache/nixpkgs-review/pr-157069/nixpkgs -qaP --xml --out-path --show-trace --meta
5 packages updated:
hepmc3 hepmc3 hepmc3 root yoda

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/syp/.cache/nixpkgs-review/pr-157069/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/157069

5 packages built:
hepmc3 python310Packages.hepmc3 python39Packages.hepmc3 root yoda-with-root
```
