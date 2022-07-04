From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: fix build on darwin
Date: Mon, 04 Jul 2022 11:26:33 +0000
Message-ID: <179880.rc912907902@nixpkgs.nixlore.dev>
In-Reply-To: <179880.patch.01660583c015@nixpkgs.nixlore.dev>
References: <179880@nixpkgs.nixlore.dev> <179880.patch.01660583c015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179880#discussion_r912907902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -18,7 +18,10 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-9zP+rWhaK4fC2Qhd0oq9WVvCkvryooYo09k7016Rbxw=";
>    };
>  
> -  cargoSha256 = "sha256-otn0XvZ0wufD+4mCGSM0hevKM+wWSvFVCKtTu/5m1uA=";
> +  cargoPatches = lib.optionals stdenv.isDarwin [ ./darwin-cargo-lock.patch ];
> +  cargoSha256 =
> +    if stdenv.isDarwin then "sha256-rkcEF/INNVn9K4p0/1M++l6lnjtZp1Srx57gkaqcKek="
> +    else "sha256-otn0XvZ0wufD+4mCGSM0hevKM+wWSvFVCKtTu/5m1uA=";

When we make the patch not conditional we don't need this. This is also ugly to update.
