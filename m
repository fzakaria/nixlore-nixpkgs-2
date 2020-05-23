From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1: Fix for pkgsMusl
Date: Sat, 23 May 2020 16:25:13 +0000
Message-ID: <88692.rc429559492@nixpkgs.nixlore.dev>
In-Reply-To: <88692.rc429558682@nixpkgs.nixlore.dev>
References: <88692@nixpkgs.nixlore.dev> <88692.rc429558682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88692#discussion_r429559492
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -33,7 +33,12 @@ stdenv.mkDerivation rec {
>  
>    NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
>  
> -  preFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +  configureFlags =
> +    # We use `isLinux` here only to avoid mass rebuilds for Darwin, where
> +    # disabling udev happens automatically. Remove `isLinux` at next big change!
> +    stdenv.lib.optional (stdenv.isLinux && !enableSystemd) "--disable-udev";

The mass rebuilds of udev and everything depending on it referred to here are caused by the configuration options changing. Since this logic was already removed in b3862e2bcf5b658730c206ba12339acbe47b7945, the mass Darwin rebuild will have already happened then, and reintroducing the unnecessary option would instead result in another mass rebuild.
