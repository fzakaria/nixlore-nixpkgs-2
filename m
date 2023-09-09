From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak posix-api
Date: Sat, 09 Sep 2023 11:59:41 +0000
Message-ID: <249745.rc1320549621@nixpkgs.nixlore.dev>
In-Reply-To: <249745.patch.860052e2c801@nixpkgs.nixlore.dev>
References: <249745@nixpkgs.nixlore.dev> <249745.patch.860052e2c801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249745#discussion_r1320549621
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2738,9 +2738,12 @@ self: super: {
> [...]
> -  # raehik has a fix pending: https://github.com/andrewthad/posix-api/pull/14
> -  posix-api = dontCheck super.posix-api;
> +  posix-api = super.posix-api.overrideScope (lself: lsuper: {
> +    primitive-unlifted = lself.primitive-unlifted_2_1_0_0;
> +
> +    # need new run-st because old requires primitive-unlifted <0.2
> +    run-st = lself.run-st_0_1_3_2;
> +  });

There is no reason why this PR should absolutely be blocked from merging, but one problem with this is that anything that depends on `posix-api`, and transitively through another path on `primitive-unlifted` or `run-st` will need to know to add overrides for `primitive-unlifted` and `run-st` as well.

What is it that you're trying to do with `posix-api` where it makes sense to unbreak it like this?

One could argue that it is always better to have more packages compiling (even it if requires messing with transitive dependencies), but I'm wondering how helpful this will be to end-users.
