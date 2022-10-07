From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 18:23:40 +0000
Message-ID: <194634.rc990394389@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990352327@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990352327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990394389
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -15,24 +15,73 @@
> [...]
> +  # }
> +# By default, we'll try to fetch a release from `github:llvm/llvm-project`
> +# corresponding to the `gitRelease` or `officialRelease` specified.
> +#
> +# You can provide your own LLVM source by specifying this arg but then it's up
> +# to you to make sure that the LLVM repo given matches the release configuration
> +# specified.
> +, monorepoSrc ? null

I was trying to make it easier for users to use an LLVM fork with nixpkgs without needing to fork nixpkgs.

For most packages this is as straight-forward as replacing `src` using `overrideAttrs`, etc. For `llvmPackages_*` it's (afaik) considerably more involved because of the number of packages that are built from the monorepo source and because of the two nested package sets (though perhaps there's a simple solution I'm missing?).

I was mainly just trying to hoist `monorepoSrc` and some of the other release parameters up to the outer `llvmPackages_15` args. I think most of the complexity was already latent in the previous solution (a consequence of supporting git, release candidate, and official release sources to maintain symmetry with `llvmPackages_git`), just unchecked:
https://github.com/NixOS/nixpkgs/blob/0bfabe2e11e091a4d37fca285e5f2a3cc45e01f2/pkgs/development/compilers/llvm/15/default.nix#L21-L27

I felt that, if exposing these knobs, it was worth adding assertions and such.

---

I was hoping this was uncontroversial enough to tack onto this PR but perhaps it's best to split it off; unlike the other changes this won't trigger rebuilds so no harm in adding it later.
