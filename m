From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 05 Dec 2021 05:02:35 +0000
Message-ID: <136107.rc762511110@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.6e4446e1868e@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.6e4446e1868e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r762511110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -77,35 +77,251 @@ self: super: let
> [...]
>    stdenv = foldl (flip id) super.stdenv staticAdapters;
>  
> +  at-spi2-atk = super.at-spi2-atk.overrideAttrs (old: {
> +    NIX_MESON_DEPENDENCY_STATIC = true;
> +    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
> +      super.mesonShlibsToStaticHook
> +    ];
> +    NIX_CFLAGS_COMPILE = "-DG_LOG_DOMAIN=\"\"\"\"";

I don't understand what is being done here.
