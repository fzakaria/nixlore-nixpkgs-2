From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-alternatives.nix: fix eval
Date: Wed, 25 May 2022 20:21:57 +0000
Message-ID: <174513.c1137812220@nixpkgs.nixlore.dev>
In-Reply-To: <174513@nixpkgs.nixlore.dev>
References: <174513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174513#issuecomment-1137812220
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't clear to me either.  The [commit](https://github.com/NixOS/nixpkgs/commit/7841b4290f72af6041163cc1bdcab6a710b0d4a5) message that added it says

> Add some ability to test the different BLAS/LAPACK implementations
> together.

Which makes sense I suppose.  I only encountered this file because I'm working on some changes that will require changes to all release-*.nix files.

What I was able to figure out was that there are two big lists of package paths.  The first is packages that require ![ILP64](https://www.intel.com/content/www/us/en/develop/documentation/mpi-developer-guide-linux/top/compiling-and-linking/ilp64-support.html) support in BLAS and LAPACK, and the second is packages that require ILP64.  Looking at which packages required which and moving them around appropriately, I was able to get this file to eval again, like it used to before ILP64 assertions were added to some of the packages.
