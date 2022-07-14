From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf-bin: add support for Linux
Date: Thu, 14 Jul 2022 01:42:59 +0000
Message-ID: <181407.rc920646490@nixpkgs.nixlore.dev>
In-Reply-To: <181407.patch.19603a74aabd@nixpkgs.nixlore.dev>
References: <181407@nixpkgs.nixlore.dev> <181407.patch.19603a74aabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181407#discussion_r920646490
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
> @@ -1,28 +1,81 @@
> [...]
> +, xorg
> +}:
>  
> -stdenv.mkDerivation rec {
> +let
> +  inherit (lib)
> +    getLib
> +    optionalAttrs

Worth it to replace two `lib.`s? This is a bit annoying for static analysis of nix files.
