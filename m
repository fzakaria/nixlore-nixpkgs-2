From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant: allow disabling pcsclite dependency
Date: Sat, 26 Jun 2021 16:13:39 +0000
Message-ID: <128182.rc659186684@nixpkgs.nixlore.dev>
In-Reply-To: <128182.patch.11c36ec0c6c8@nixpkgs.nixlore.dev>
References: <128182@nixpkgs.nixlore.dev> <128182.patch.11c36ec0c6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128182#discussion_r659186684
X-GitHub-Login: SuperSandro2000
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

Overwriting random packages to null is an anti pattern, generally does not work unless explicitly tested and not discoverable. Please add an option named something like withPcsclite instead.
