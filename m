From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlx-cli: fix darwin build
Date: Wed, 24 Mar 2021 12:55:53 +0000
Message-ID: <117443.rc600450612@nixpkgs.nixlore.dev>
In-Reply-To: <117443.patch.c187d3f0540f@nixpkgs.nixlore.dev>
References: <117443@nixpkgs.nixlore.dev> <117443.patch.c187d3f0540f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117443#discussion_r600450612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -17,7 +17,8 @@ rustPlatform.buildRustPackage rec {
>    cargoBuildFlags = [ "-p sqlx-cli" ];
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ openssl ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks;

Is openssl required on darwin or only on linux?
