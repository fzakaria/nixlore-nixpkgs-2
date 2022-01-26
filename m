From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Wed, 26 Jan 2022 06:21:54 +0000
Message-ID: <156808.rc792340461@nixpkgs.nixlore.dev>
In-Reply-To: <156808.r863143588@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev> <156808.r863143588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#discussion_r792340461
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
> @@ -24,6 +24,14 @@ buildPythonPackage rec {
>      sha256 = "00xib6zv9pwid2q7wcr109qj3fa3g3b852skz8444kw7r0qxy7z3";
>    };
>  
> +  # Note that `checkInputs` packages are also available at python build time of
> +  # this package, but not at build time of packages that depend on it. This
> +  # means that although chex builds fine without this patch, its reverse
> +  # dependencies will not.
> +  patchPhase = ''

postPatch
