From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Mon, 26 Feb 2024 16:22:00 +0000
Message-ID: <257234.rc1502939441@nixpkgs.nixlore.dev>
In-Reply-To: <257234.patch.8bbea7f83608@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.patch.8bbea7f83608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1502939441
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-dependencies.nix b/pkgs/build-support/replace-dependencies.nix
> @@ -0,0 +1,140 @@
> [...]
> +# };
> +# This will first rebuild glibc and libwebp with your security patches.
> +# Then it copies over firefox (and all of its dependencies) without rebuilding further.
> +# In particular, the glibc dependency of libwebp will be replaced by the patched version as well.
> +#
> +# In rare cases, it is possible for the replacement process to cause breakage (for example due to checksum mismatch).
> +# The cutoffPackages argument can be used to exempt the problematic packages from the replacement process.
> +{ drv, replacements, cutoffPackages ? [ ], verbose ? true }:

Question: should the `cutoffPackages` default to `map (x: x.newDependency) replacements`, as in the case of the backward-compatible `replaceDependency`?
