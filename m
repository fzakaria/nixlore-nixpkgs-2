From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 06 Apr 2023 04:47:26 +0000
Message-ID: <209870.c1498486951@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1498486951
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix is here: https://github.com/NixOS/nixpkgs/pull/224944

Sorry about the mess.

Hashes match again:

```
# before 209870
$ git reset --hard 867440983fa5c542a677e30cee581e5f37531052
HEAD is now at 867440983fa5 Merge staging-next into staging
$ nix-instantiate . -A gcc --argstr localSystem aarch64-darwin
/nix/store/hvxzhiy871sq7jsiq3qhywzp37sga0r4-gcc-wrapper-12.2.0.drv

# after 209870 plus 224944
$ git fetch https://github.com/NixOS/nixpkgs/ pull/209870/head; git reset --hard FETCH_HEAD
From https://github.com/NixOS/nixpkgs
 * branch                      refs/pull/209870/head -> FETCH_HEAD
HEAD is now at 6c209e862e18 emacs: path fixes resulting from libgccjit changes
$ git fetch https://github.com/NixOS/nixpkgs/ pull/224944/head
From https://github.com/NixOS/nixpkgs
 * branch                      refs/pull/224944/head -> FETCH_HEAD
$ git cherry-pick FETCH_HEAD
Auto-merging pkgs/development/compilers/gcc/11/default.nix
[pr/fix-amjoseph-stupidity 8465718e1212] gcc: do not --disable-bootstrap, create libgcc output, or create checksum output on Darwin
 Date: Wed Apr 5 21:31:17 2023 -0700
 4 files changed, 4 insertions(+), 4 deletions(-)
$ nix-instantiate . -A gcc --argstr localSystem aarch64-darwin
/nix/store/hvxzhiy871sq7jsiq3qhywzp37sga0r4-gcc-wrapper-12.2.0.drv
```

@alyssais I'm looking at `pkgsMusl.stdenv` right now.
