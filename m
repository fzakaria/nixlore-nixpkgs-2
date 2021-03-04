From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers
Date: Thu, 04 Mar 2021 02:43:26 +0000
Message-ID: <115028.rc587006712@nixpkgs.nixlore.dev>
In-Reply-To: <115028.rc586929977@nixpkgs.nixlore.dev>
References: <115028@nixpkgs.nixlore.dev> <115028.rc586929977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115028#discussion_r587006712
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, curl, dmd, libevent, rsync }:
> +{ lib, stdenv, fetchFromGitHub, curl, libevent, rsync, ldc ? null, dcompiler ? ldc }:

There are 3 D compilers (sharing the dmd frontend):

- dmd (the reference upstream compiler)
- gdc (GCC-based) and 
- ldc (LLVM-based)
https://dlang.org/download.html

Each of the 3 have their strong points:

- D generally but dmd in particular has the reputation of being extremely fast at compiling (so much so that some use it for scripting)
- gdc and ldc produce faster (and usually smaller) binaries
- gdc and ldc target more architectures
- until recently gdc has lagged in having up to date versions of D (while ongoing integration work takes place), but it appears this may be about to change as it is reported today via Hacker News that D is now an official part of GCC
  - https://news.ycombinator.com/item?id=26332312
  - https://gcc.gnu.org/git/?p=gcc.git;a=tree;f=gcc/d;h=557fd0c0954abe5d45c8c394b7e6416710c72e59;hb=refs/heads/master
- ldc is pretty much in sync with dmd being updated within days
