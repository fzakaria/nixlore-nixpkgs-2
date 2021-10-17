From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Sun, 17 Oct 2021 02:46:06 +0000
Message-ID: <140828.rc730342829@nixpkgs.nixlore.dev>
In-Reply-To: <140828.patch.ac6f34a6698d@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev> <140828.patch.ac6f34a6698d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#discussion_r730342829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
> @@ -98,7 +106,8 @@ stdenv.mkDerivation rec {
>      texlive.bin.core # kpathsea for DVI support
>    ] ++ lib.optional supportXPS libgxps
>      ++ lib.optionals supportMultimedia (with gst_all_1; [
> -      gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav ]);
> +      gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav ])
> +    ++ lib.optional withPantheon pantheon.granite;

We are trying to move away to always using `optionals` and one dependency per line in gnome packages.
