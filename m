From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.6.1 -> 1.6.4
Date: Mon, 25 Oct 2021 12:08:27 +0000
Message-ID: <141836.rc735534326@nixpkgs.nixlore.dev>
In-Reply-To: <141836.patch.b422568e31d3@nixpkgs.nixlore.dev>
References: <141836@nixpkgs.nixlore.dev> <141836.patch.b422568e31d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141836#discussion_r735534326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -54,15 +49,15 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional (withSVGBackend == "librsvg") librsvg;
>  
>    mesonBuildType = "release";
>  
>    mesonFlags = [
> -    (mesonFeatureFlag "enable-cairo" enableCairo)
> -    (mesonFeatureFlag "enable-png" enablePNG)
> -    (mesonFeatureFlag "enable-svg" enableSVG)

Why are we no longer using mesonFeatureFlag at least for cairo?
