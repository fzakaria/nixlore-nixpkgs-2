From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sozu: 0.11.46 -> 0.11.50; fix Darwin build
Date: Mon, 12 Oct 2020 15:39:56 +0000
Message-ID: <100290.rc503379385@nixpkgs.nixlore.dev>
In-Reply-To: <100290.rc503330997@nixpkgs.nixlore.dev>
References: <100290@nixpkgs.nixlore.dev> <100290.rc503330997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100290#discussion_r503379385
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
> @@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "5WOigCiQZQ5DaTd15vV8pUh8Xl3UIe9yLG1ptUtY+iA=";
>  
> -  buildInputs = stdenv.lib.optionals stdenv.isDarwin
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin
>      [ darwin.apple_sdk.frameworks.Security ];

Yes, `optional` returns an array as well, for more details look at https://github.com/NixOS/nixpkgs/blob/7db09ea70a39f153536bc651984765e626a2ca1b/lib/lists.nix#L242-LL270
