From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 10:57:04 +0000
Message-ID: <112500.rc572788163@nixpkgs.nixlore.dev>
In-Reply-To: <112500.patch.4a4da22674b0@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev> <112500.patch.4a4da22674b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#discussion_r572788163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -60,19 +61,22 @@ in rustPlatform.buildRustPackage rec {
>      hash = "sha256-rQ2hRV52naEf6PvRsWVCTN7B1oXAQGmnpJw4iIdhamw=";
>    };
>  
> -  cargoSha256 = "sha256-BoHIN/519Top1NUBjpB/oEMqi86Omt3zTQcXFWqrek0=";
> +  cargoDeps = fetchCargoTarball {
> +    inherit src sourceRoot;
> +    sha256 = "sha256-BUiF89lw/QCbifGVD50VpKUl/U+0Kz/508nSaCAdi2k=";

When updating I need to invalidate both hashes first, right?
