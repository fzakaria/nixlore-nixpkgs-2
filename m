From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 14 Sep 2023 17:40:29 +0000
Message-ID: <235226.rc1326318403@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259903688@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259903688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1326318403
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +, ninja
> +, openssl
> +, python3
> +, ragel
> +, yasm
> +, zlib
> +, cudaSupport ? config.cudaSupport or false
> +, cudaPackages ? {}

Not necessary since https://github.com/NixOS/nixpkgs/pull/224068/files#diff-1977c7748af8b43b92093d2383e23e88c4df10a702578fbe885675a0956a2f1f

I guess we forgot to reflect this in the documentation

EDIT: sorry, I'm clumsy. The `cudaPackages` is defined in `all-packages.nix`, it's always been present, but the docs and other derivations do use `?  { }` for historical reasons, so it's OK to keep as is.

However, the `or false` in `cudaSupport` should be dropped, iirc that's reflected in the unstable documentation too
