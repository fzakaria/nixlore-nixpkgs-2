From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Fri, 05 Mar 2021 15:46:08 +0000
Message-ID: <115197.rc588403918@nixpkgs.nixlore.dev>
In-Reply-To: <115197.rc588396900@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev> <115197.rc588396900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#discussion_r588403918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wrangler/default.nix b/pkgs/development/tools/wrangler/default.nix
> @@ -13,15 +13,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>    buildInputs = lib.optionals stdenv.isLinux [ openssl ]
> -    ++ lib.optionals stdenv.isDarwin [
> -      curl
> -      darwin.apple_sdk.frameworks.Security
> -      darwin.apple_sdk.frameworks.CoreServices
> -      darwin.apple_sdk.frameworks.CoreFoundation
> -    ];
> +    ++ lib.optionals stdenv.isDarwin [ curl CoreFoundation CoreServices Security ];

I have no idea. @Br1ght0ne
