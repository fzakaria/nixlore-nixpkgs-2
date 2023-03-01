From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 01:56:24 +0000
Message-ID: <217728.rc1121023511@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1121023511
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -19,30 +19,10 @@ let
> [...]
> -    ln -s $logo $out/share/plymouth/themes/spinner/watermark.png
> -
> -    # Logo for spinfinity theme
> -    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/106
> -    mkdir -p $out/share/plymouth/themes/spinfinity
> -    ln -s $logo $out/share/plymouth/themes/spinfinity/header-image.png
> -  '';
> -

This actually is needed, else the logo file won't exist when building stage-1-initrd and give errors about it
