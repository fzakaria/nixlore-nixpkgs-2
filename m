From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 14:35:13 +0000
Message-ID: <212282.rc1086718659@nixpkgs.nixlore.dev>
In-Reply-To: <212282.patch.3be7ea8c891b@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.patch.3be7ea8c891b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086718659
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/pkg-config-packages.nix b/pkgs/test/pkg-config-packages.nix
> @@ -0,0 +1,81 @@
> [...]
> +    inherit moduleName;
> +    meta = {
> +      description = "Test whether ${pkg.name} exposes pkg-config module ${moduleName}";
> +    }
> +    # Make sure licensing info etc is preserved, as this is a concern for e.g. cache.nixos.org,
> +    # as hydra can't check this meta info in dependencies.
> +    # The test itself is just Nixpkgs, with MIT license.
> +    // builtins.intersectAttrs

I'd just update the `meta` of the source package instead which seems more comprehensible – hydra will behave the same for both (i.e. `pkg.meta // { description = … ; }`). The new `meta` set is run through `mkDerivation` anyways.
