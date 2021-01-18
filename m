From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: init at 1.5
Date: Mon, 18 Jan 2021 17:18:33 +0000
Message-ID: <109736.rc559709683@nixpkgs.nixlore.dev>
In-Reply-To: <109736.rc559503770@nixpkgs.nixlore.dev>
References: <109736@nixpkgs.nixlore.dev> <109736.rc559503770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109736#discussion_r559709683
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rpi-imager/default.nix b/pkgs/tools/misc/rpi-imager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cmake,
> +  curl,
> +  libarchive,
> +  util-linux,
> +  qt5
> +}:
> +
> +mkDerivation rec {

I did this at first, but [chapter 15.20 of the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt) says otherwise:

> Use mkDerivation instead of stdenv.mkDerivation. mkDerivation is a wrapper around stdenv.mkDerivation which applies some Qt-specific settings. This deriver accepts the same arguments as stdenv.mkDerivation; refer to Chapter 6, The Standard Environment for details.

Maybe we need some more clarification there.
