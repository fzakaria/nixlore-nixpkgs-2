From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix some instances of packages not taken from buildPackages
Date: Sun, 20 Jun 2021 02:59:42 +0000
Message-ID: <127494.rc654867812@nixpkgs.nixlore.dev>
In-Reply-To: <127494.patch.d12ed89bda17@nixpkgs.nixlore.dev>
References: <127494@nixpkgs.nixlore.dev> <127494.patch.d12ed89bda17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127494#discussion_r654867812
X-GitHub-Login: cdepillabout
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

I'm not very familiar with cross compilation stuff.

My understanding is that you want to get tools/libraries from `buildPackages` when they are used at build time on the build platform.  And you should get stuff from `pkgs` (or some variant of hostPkgsDrv or whatever) when you want to get tools/libraries that are used during runtime on the host platform.

In the case of cross-compilation, the build platform and the host platform will be different, so you have to be careful whether you get tools from `buildPackages` or `pkgs`.  But in the case of non-cross-compilation, you don't have to be careful whether you get things from `buildPackages` or `pkgs`, because they are the same.

------------------------------------------

Assuming the above is correct, my question here is as follows:

Aren't `testToolDepends` mostly binaries that are needed while running the tests?  Shouldn't they be binaries that match the host platform, since the test binaries are all going to be run on the host platform?

------------------------------------------

_edit_: Although now that I think about it, maybe you're goal is for static compilation to work well.  In the cross-compilation here, I think the build platform will be normal dynamically-linked glibc, and the host platform will be statically-linked musl.

In this case, I imagine that the test tool depends _should_ be taken from the dynamically-linked glibc build platform, since that is bound to have more packages working (and a lot of these packages will probably already be in /nix/store).

I guess it is generally not easy to run the tests anyway if you are actually cross compiling for a completely different architecture, so maybe the above point doesn't matter.

If this PR is actually to help with static linking, then maybe you can ping nh2 for a review?  I'd be surprised if he didn't have an opinion on this.
