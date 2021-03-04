From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: build against system OpenSSL
Date: Thu, 04 Mar 2021 11:19:21 +0000
Message-ID: <115057.rc587382767@nixpkgs.nixlore.dev>
In-Reply-To: <115057.patch.3e2943ab8eda@nixpkgs.nixlore.dev>
References: <115057@nixpkgs.nixlore.dev> <115057.patch.3e2943ab8eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115057#discussion_r587382767
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wrangler/default.nix b/pkgs/development/tools/wrangler/default.nix
> @@ -13,16 +13,21 @@ rustPlatform.buildRustPackage rec {
> [...]
>      ++ lib.optionals stdenv.isDarwin [
>        curl
>        darwin.apple_sdk.frameworks.Security
>        darwin.apple_sdk.frameworks.CoreServices
>        darwin.apple_sdk.frameworks.CoreFoundation
>      ];
>  
> +  cargoBuildFlags = [

Might be easier to use `OPENSSL_NO_VENDOR` for this? (also the intent would be unambiguous)
