From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shotcut: 21.09.20 -> 23.07.29
Date: Sun, 20 Aug 2023 20:17:21 +0000
Message-ID: <250186.rc1299429881@nixpkgs.nixlore.dev>
In-Reply-To: <250186.patch.4a963eac11cf@nixpkgs.nixlore.dev>
References: <250186@nixpkgs.nixlore.dev> <250186.patch.4a963eac11cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250186#discussion_r1299429881
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -10,29 +9,29 @@
> [...]
> +, stdenv
> +, fftw
>  }:
>  
>  assert lib.versionAtLeast mlt.version "6.24.0";
>  
> -mkDerivation rec {
> +stdenv.mkDerivation rec {

suggest using `finalAttrs` instead of `rec`, so that overriding doesn't require respecifying cmakeflags
https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
