From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: add collection variant patch
Date: Thu, 07 Jul 2022 20:26:59 +0000
Message-ID: <170915.rc916254616@nixpkgs.nixlore.dev>
In-Reply-To: <170915.patch.54b7074d065b@nixpkgs.nixlore.dev>
References: <170915@nixpkgs.nixlore.dev> <170915.patch.54b7074d065b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170915#discussion_r916254616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-tui/default.nix b/pkgs/applications/audio/spotify-tui/default.nix
> @@ -11,7 +11,40 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  ];
> +
> +  preBuild = let
> +    rspotify = stdenv.mkDerivation rec {
> +      pname = "rspotify";
> +      version = "0.10.0";
> +
> +      src = fetchurl {

This should be done via fetchCrate
