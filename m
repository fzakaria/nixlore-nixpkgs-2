From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 11:18:06 +0000
Message-ID: <217728.rc1121549779@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1121023511@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1121023511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1121549779
X-GitHub-Login: jtojnar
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

Is this not sufficient for stage-1?

https://github.com/NixOS/nixpkgs/blob/54b1d155046952c41c79bb0a7da834f52effe3b4/nixos/modules/system/boot/plymouth.nix#L164

Or if it is maybe keep the first five lines and have the rest of the symlinks in the derivation?
