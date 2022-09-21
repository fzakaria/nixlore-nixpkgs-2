From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Wed, 21 Sep 2022 16:38:37 +0000
Message-ID: <192265.rc976761956@nixpkgs.nixlore.dev>
In-Reply-To: <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev> <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#discussion_r976761956
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -64,4 +64,38 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    };
> +  passthru = {
> +    sources = {
> +        "aarch64-darwin" = fetchurl {
> +            url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-aarch64.zip";
> +            sha256 = "sha256-R17Ga4C6PSxfL1bz6IBjx0dYFmX93i0y8uqxG1eZKd4=";
> +        }; 
> +        "aarch64-linux" = {

Missing fetchurl for the others.
