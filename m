From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cython: restrict patch to python versions where the API exists
Date: Fri, 28 Oct 2022 16:02:48 +0000
Message-ID: <198302.c1295173219@nixpkgs.nixlore.dev>
In-Reply-To: <198302@nixpkgs.nixlore.dev>
References: <198302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198302#issuecomment-1295173219
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you apply https://github.com/cython/cython/commit/e337825cdcf5e94d38ba06a0cb0188e99ce0cc92 atop the currently-applied patch instead of removing it? It effectively reverts the changes in `Cython/Utility/ExtensionTypes.c` (because they were upstreamed to Python 3.8+) but does not revert the `Cython/Compiler/*` changes, meaning that Cython will still use trashcan support (the upstream version now). Thanks!

The observable effect of removing the patch would be stack overflows when running Sage tests, with backtraces similar to the one in https://trac.sagemath.org/ticket/27267.
