From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 12:03:58 +0000
Message-ID: <217728.rc1121610798@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1121023511@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1121023511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1121610798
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

No because the extra-utils build logic tries to resolve symlinks when copying for reasons that aren't clear to me. But also having "installed" files in the nix store for an average package that point out of the Nix store to files that possibly do not exist and are system-config dependent feels wrong to me (but it does feel fine for, e.g., NixOS modules to do this since they define /etc anyway)

Edit: The reasons it copies with resolving symlinks are because it needs to have zero references to other store paths. I figured that out at some point
