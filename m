From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support
Date: Sat, 02 Jul 2022 12:06:42 +0000
Message-ID: <179823.rc912356100@nixpkgs.nixlore.dev>
In-Reply-To: <179823.rc912328137@nixpkgs.nixlore.dev>
References: <179823@nixpkgs.nixlore.dev> <179823.rc912328137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179823#discussion_r912356100
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -671,7 +673,14 @@ stdenv.mkDerivation {
>    preFixup = lib.optionalString withEfi ''
>      mv $out/lib/systemd/boot/efi $out/dont-strip-me
>    '';
> -  postFixup = lib.optionalString withEfi ''
> +
> +  # Wrap in the correct path for LUKS2 tokens. Must be after the fixup phase
> +  # or the rpath cleanup removes the directories again.

No.
