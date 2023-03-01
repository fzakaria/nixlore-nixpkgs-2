From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 01:58:31 +0000
Message-ID: <217728.rc1121024711@nixpkgs.nixlore.dev>
In-Reply-To: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1121024711
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,93 @@
> [...]
> +    ln -s "/etc/plymouth/logo.png" "$out/etc/plymouth/logo.png"
> +    # Logo for spinfinity theme
> +    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/106
> +    ln -s "/etc/plymouth/logo.png" "$out/share/plymouth/themes/spinfinity/header-image.png"
> +    # Logo for bgrt theme
> +    # Note this is technically an abuse of watermark for the bgrt theme
> +    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/95#note_813768
> +    ln -s "/etc/plymouth/logo.png" "$out/share/plymouth/themes/spinner/watermark.png"

See above comment about logo file needing to exist while building stage-1-initrd. If we revert to adding the `plymouthLogos` derivation again, this whole `postInstall` hook can be removed
