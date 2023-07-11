From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:24:56 +0000
Message-ID: <235226.rc1259905275@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.fc84d025c6c6@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.fc84d025c6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259905275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -1,64 +1,63 @@
> [...]
> -    broken = withCuda;
> -  };
> +  meta =
> +    catboost.meta
> +    // {
> +      # ERROR: catboost-1.2-cp310-cp310-macosx_11_0_x86_64.whl is not a supported wheel on this platform.
> +      # relates https://github.com/NixOS/nixpkgs/issues/229864
> +      broken = stdenv.isDarwin && stdenv.isx86_64;

not sure if meta.platforms is more appropriate here
