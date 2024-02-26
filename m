From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Mon, 26 Feb 2024 18:55:16 +0000
Message-ID: <257234.rc1503143331@nixpkgs.nixlore.dev>
In-Reply-To: <257234.rc1502939441@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev> <257234.rc1502939441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#discussion_r1503143331
X-GitHub-Login: alois31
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

Certainly not, because it completely nullifies one of the two big advantages of `replaceDependencies` (namely, replacing dependencies in other replacements as well); in fact it would even make it worse because the old workaround of choosing the order carefully does not work any more for the NixOS option.
