From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: Fix systemd-cryptenroll TPM2 + fix systemd-tmpfiles-setup-dev.service
Date: Mon, 02 May 2022 13:53:29 +0000
Message-ID: <171242.rc862865328@nixpkgs.nixlore.dev>
In-Reply-To: <171242.patch.e01a0827677c@nixpkgs.nixlore.dev>
References: <171242@nixpkgs.nixlore.dev> <171242.patch.e01a0827677c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171242#discussion_r862865328
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -674,7 +670,14 @@ stdenv.mkDerivation {
>    preFixup = lib.optionalString withEfi ''
>      mv $out/lib/systemd/boot/efi $out/dont-strip-me
>    '';
> -  postFixup = lib.optionalString withEfi ''
> +
> +  postFixup = ''
> +    # Wrap in the correct path for LUKS2 tokens. Must be after the fixup phase
> +    # or the rpath cleanup removes the directories again.

This comment doesn't look right. Down there, we set `LD_LIBRARY_PATH`, not set rpath. Also, I'd propose moving the comment above `postFixup`, so iterating on the comment itself doesn't trigger rebuilds.
