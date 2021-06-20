From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix some instances of packages not taken from buildPackages
Date: Sun, 20 Jun 2021 11:15:46 +0000
Message-ID: <127494.rc654918929@nixpkgs.nixlore.dev>
In-Reply-To: <127494.rc654867812@nixpkgs.nixlore.dev>
References: <127494@nixpkgs.nixlore.dev> <127494.rc654867812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127494#discussion_r654918929
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -680,7 +680,7 @@ self: super: builtins.intersectAttrs super {
>    postgresql-pure = dontCheck super.postgresql-pure;
>  
>    retrie = overrideCabal super.retrie (drv: {
> -    testToolDepends = [ pkgs.git pkgs.mercurial ];
> +    testToolDepends = [ pkgs.buildPackages.git pkgs.buildPackages.mercurial ];

> Aren't testToolDepends mostly binaries that are needed while running the tests? Shouldn't they be binaries that match the host platform, since the test binaries are all going to be run on the host platform?

The changes to the test tool dependencies were committed by accident. You are right philosophically: tests are to test what we are building and thus only have significance on the host platform, so anything tests need at runtime belongs to the host platform. What is necessary to build the tests would belong to the build platform.

However, as I explain in the commit message for f1dfc2a008ed92191bde5b76b045e5e41c6cb2c7, we don't need to care about this *at all*. We can't execute the tests anyways since we can't run the test binary on the build platform. Thus tests are always disabled when cross compiling:

> Note that this has intentionally not been for test tool dependencies:
> Like in `stdenv.mkDerivation` we need to view tests as being executed
> on the *host platform* which is why we can't run tests while cross
> compiling anyways. In practice this is not an important distinction,
> though: `pkgs.buildPackages` and `pkgs` are almost identical in the
> native case.

---

> In this case, I imagine that the test tool depends should be taken from the dynamically-linked glibc build platform, since that is bound to have more packages working (and a lot of these packages will probably already be in /nix/store).

In this case we also don't run test and it may be quite some effort to get them working at this point if we ever wanted to do that. Theoretically we could change the behavior of `stdenv.mkDerivation` to do a check if the build platform can execute binaries for the host platform to decide whether to execute tests, but this is not the case at the moment.

My intention with this PR is mainly to fix instances of packages which would fail to cross compile because of executable format errors because a build time dependency comes from the wrong package set.
