From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmtp: 1.1.18 -> 1.1.19
Date: Sun, 26 Dec 2021 17:20:59 +0000
Message-ID: <144290.rc775266642@nixpkgs.nixlore.dev>
In-Reply-To: <144290.patch.0d1e63dd1d06@nixpkgs.nixlore.dev>
References: <144290@nixpkgs.nixlore.dev> <144290.patch.0d1e63dd1d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144290#discussion_r775266642
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmtp/default.nix b/pkgs/development/libraries/libmtp/default.nix
> @@ -24,30 +31,26 @@ stdenv.mkDerivation rec {
> [...]
> +  propagatedBuildInputs = [ libusb1 ];
> +
> +  preConfigure = "./autogen.sh";
>  
> -  preConfigure = ''
> -    ./autogen.sh
> -  '';
> +  configureFlags = [ "--with-udev=${placeholder "out"}/lib/udev" ];

Apparently this change moved the udev rules for libmtp from the `bin` to the `out` output, but `nixos/modules/services/desktops/gvfs.nix` still expects these rules to be in the `bin` output:
https://github.com/NixOS/nixpkgs/blob/fcb125441fdefeeea3e3f0a6dce725e7bce44fc7/nixos/modules/services/desktops/gvfs.nix#L57
Therefore the udev rules for libmtp do not get applied, which breaks access to MTP devices for users.

Should the udev rules be returned to the `bin` output, or should the `gvfs` module be adjusted to refer to `pkgs.libmtp.out` instead? (Note that plain `pkgs.libmtp` also refers to the `bin` output and therefore does not work in `services.udev.packages` at the moment.)

This problem also affects the NixOS 21.11 release.
