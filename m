From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: fix cross compilation and add advanced options
Date: Tue, 01 Aug 2023 16:15:23 +0000
Message-ID: <244670.rc1280870305@nixpkgs.nixlore.dev>
In-Reply-To: <244670.patch.e80f51a51493@nixpkgs.nixlore.dev>
References: <244670@nixpkgs.nixlore.dev> <244670.patch.e80f51a51493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244670#discussion_r1280870305
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
> @@ -66,21 +108,70 @@ stdenv.mkDerivation rec {
> [...]
> +    buildPackages.python3
>    ];
>  
> -  configureFlags = [
> +  configureFlags = let
> +    # cross-compiling: clippy is compiled with the build host toolchain, split it out to ease
> +    # navigation in dependency hell
> +    clippy-helper = buildPackages.callPackage ./clippy-helper.nix { frr_version = version; frr_source=src; };

clippy-helper is not overridable anymore now I believe
