From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 18 Jul 2021 10:16:22 +0000
Message-ID: <130441.c882033415@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-882033415
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * Build a couple haskell packages from `pkgsMusl.haskellPackages`.  I think it makes sense to have this, since we have a similar thing for `pkgsStatic`.  This is in [3981ec7](https://github.com/NixOS/nixpkgs/commit/3981ec793e98061664ab060126aff37ab6d96c2c).  We can always remove this if it ends up failing.  @nh2, would you like me to add these packages to your `muslGHCs` aggregate job?  I imagine you might be interested if any of these Haskell packages fail to build on musl.

Note that these packages are not actually built with the `pkgsMusl.haskell.compiler.*` GHCs (as explained for `pkgsStatic` above).

We'd need a different test to check if these compilers are working as intended.
