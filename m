From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 21:26:34 +0000
Message-ID: <158534.rc808467307@nixpkgs.nixlore.dev>
In-Reply-To: <158534.patch.f609108c871c@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.patch.f609108c871c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r808467307
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -14,7 +14,9 @@ stdenv.mkDerivation rec {
>      });
>  
>    nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [ libX11 libxcb libXrandr vulkan-headers wayland ];
> +  buildInputs = [ vulkan-headers ]
> +    ++ lib.optionals (!stdenv.isDarwin) [ libX11 libxcb libXrandr wayland ];
> +  propagatedBuildInputs = lib.optional stdenv.isDarwin darwin.moltenvk;

MoltenVK is an ICD; it should not be a direct dependency of vulkan-loader, for the same reason that e.g. mesa isn't. If a package depends on vulkan-loader, then it relies on vulkan-loader to search the environment at *runtime* to find a suitable ICD. On NixOS this is mediated via `addOpenGLRunpath.driverLink` below. If that doesn't already work on darwin, a similar mechanism should be developed; perhaps instead supply `-DSYSCONFDIR=${moltenvk}/share`, though in the long run a mechanism which admits other ICDs (e.g. llvmpipe) would be preferred.
