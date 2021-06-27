From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant: allow disabling pcsclite dependency
Date: Sun, 27 Jun 2021 07:14:47 +0000
Message-ID: <128182.rc659275700@nixpkgs.nixlore.dev>
In-Reply-To: <128182.rc659186684@nixpkgs.nixlore.dev>
References: <128182@nixpkgs.nixlore.dev> <128182.rc659186684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128182#discussion_r659275700
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace Makefile --replace /usr/local $out
>      export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE \
>        -I$(echo "${lib.getDev libnl}"/include/libnl*/) \
> -      -I${lib.getDev pcsclite}/include/PCSC/"
> +      ${optionalString (pcsclite != null) "-I${lib.getDev pcsclite}/include/PCSC/"}"

Fixed!
