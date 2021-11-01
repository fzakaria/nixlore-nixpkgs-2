From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.6.1 -> 1.6.4
Date: Mon, 01 Nov 2021 00:33:46 +0000
Message-ID: <141836.rc739900449@nixpkgs.nixlore.dev>
In-Reply-To: <141836.rc735534326@nixpkgs.nixlore.dev>
References: <141836@nixpkgs.nixlore.dev> <141836.rc735534326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141836#discussion_r739900449
X-GitHub-Login: polykernel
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

I inlined the mesonFeatureFlag as it is only required for cairo as of 1.6.4. I thought the function was sufficiently straight-forward and mainly for organizational purposes. I can add it back if it is desired for clarity.
