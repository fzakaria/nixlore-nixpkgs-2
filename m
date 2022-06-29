From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit hash is not deterministic anymore
Date: Wed, 29 Jun 2022 22:05:03 +0000
Message-ID: <179623.c1170540025@nixpkgs.nixlore.dev>
In-Reply-To: <179623@nixpkgs.nixlore.dev>
References: <179623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179623#issuecomment-1170540025
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick investigation. First of all: I was able to produce the same results as the OP on my machine.

My initial investigation led me to believe that this behavior is caused by 2 bugs. One introduced by commit https://github.com/NixOS/nixpkgs/commit/1dfaad73ed98254c1c0522156fe45b115e0a8eb4 and the other one being unrelated to this commit.

The bug introduced by the commit in question is that `nix-prefetch-git` seems to use `leaveDotGit = true` in situations where it shouldn't.

The second bug is that specifying `leaveDotGit=true` produces non deterministic results. Evidence for this is provided by the following experiment:

I checked out a revision of `nixpkgs` that was before https://github.com/NixOS/nixpkgs/commit/1dfaad73ed98254c1c0522156fe45b115e0a8eb4

```
$ git log --oneline pkgs/build-support/fetchgit/  | head
e4bf881ee0f3 Merge pull request #177575 from seppeljordan/nix-prefetch-git-fix
1dfaad73ed98 nix-prefetch-git: Fix inconsistency with fetchgit regarding deepClone
5ed494413046 fetchgit: allow passing allowedRequisites through to stdenv.mkDerivation
7aae279ad9aa unstableGitUpdater: fix updating fetchzip-based sources
[...]

$ git checkout 5ed494413046
Note: switching to '5ed494413046'.

You are in 'detached HEAD' state. You can look around, make experimental
[...]
```

No I ran the same experiment as the OP suggested but instead of using `leaveDotGit = false` I used `leaveDotGit = true`.

```
$ nix repl .
Welcome to Nix 2.8.1. Type :? for help.

Loading '.'...
Added 16549 variables.

nix-repl> :b fetchgit { url = "https://github.com/NixOS/nixpkgs.git"; rev = "15e41e3edfaa82c4a3aa2d1527fd142d59bdba7f"; fetchSubmodules = false; leaveDotGit = true; deepClone = false; sha256 = lib.fakeSha256; }
error: hash mismatch in fixed-output derivation '/nix/store/9wvf98lwrshxm4slwikkckmqz9sbp0ai-nixpkgs-15e41e3.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-tqhPzXpyGaBU3Uy6B8/lraTjJFnpK/XeH0ozL6H0EmY=
[0 built (1 failed)]
nix-repl> :b fetchgit { url = "https://github.com/NixOS/nixpkgs.git"; rev = "15e41e3edfaa82c4a3aa2d1527fd142d59bdba7f"; fetchSubmodules = false; leaveDotGit = true; deepClone = false; sha256 = lib.fakeSha256; }
error: hash mismatch in fixed-output derivation '/nix/store/9wvf98lwrshxm4slwikkckmqz9sbp0ai-nixpkgs-15e41e3.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-Hs9TXXmpqTpB6DHLX/iij/qumIM/YJkrAyvUSklZqbQ=
[0 built (2 failed)]
```

As you can see I got two different results for the same `fetchgit` call.

I suggest that https://github.com/NixOS/nixpkgs/commit/1dfaad73ed98254c1c0522156fe45b115e0a8eb4 should be reverted to mitigate the damage by the bug it introduced. I don't know `git` well enough to do anything about "the other bug".
