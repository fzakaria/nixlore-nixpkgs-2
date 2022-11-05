From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stellarium: 1.0 -> 1.1
Date: Sat, 05 Nov 2022 12:49:47 +0000
Message-ID: <199530.rc1014631716@nixpkgs.nixlore.dev>
In-Reply-To: <199530.patch.e562fc6e0535@nixpkgs.nixlore.dev>
References: <199530@nixpkgs.nixlore.dev> <199530.patch.e562fc6e0535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199530#discussion_r1014631716
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -19,28 +21,36 @@
> [...]
>  
> +  # hotfix for coredump on launch: https://github.com/Stellarium/stellarium/issues/2799
> +  patches = [(fetchpatch {
> +    url = "https://github.com/Stellarium/stellarium/commit/8cc15658a66230ebfc2346750f443815ae210804.patch";
> +    includes = [ "src/core/Dithering.hpp" ];
> +    hash = "sha256-OLWfApPV33EvLpduoTFkROC44rHFKM7PSLaVFBZqSqA=";
> +  })];
> +

Do we need this patch, when building with Qt 6? It does seem to work without the patch. Upstream also only updated the `win-qt5` assets: https://github.com/Stellarium/stellarium/releases/tag/v1.1
