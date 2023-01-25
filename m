From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 15:55:50 +0000
Message-ID: <212282.rc1086823320@nixpkgs.nixlore.dev>
In-Reply-To: <212282.rc1086718659@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.rc1086718659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086823320
X-GitHub-Login: roberth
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

It isn't equivalent to the original package though, so I'd rather be conservative in terms of what we inherit. For example, the description would be wrong. For instance, your suggestion would copy the `longDescription`, which is wrong.
