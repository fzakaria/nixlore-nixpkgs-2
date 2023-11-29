From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Wed, 29 Nov 2023 05:48:17 +0000
Message-ID: <260241.rc1408775457@nixpkgs.nixlore.dev>
In-Reply-To: <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.patch.71d776b8c263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1408775457
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -30,23 +30,38 @@ let
> [...]
>  
>      memtest86 = optionalString cfg.memtest86.enable pkgs.memtest86plus;
>  
>      netbootxyz = optionalString cfg.netbootxyz.enable pkgs.netbootxyz-efi;
>  
> +    checkMountpoints = pkgs.writeShellScript "check-mountpoints" ''
> +      fail() {
> +        echo "$1 = '$2' is not a mounted partition. Is the path configured correctly?"

Should go to stderr.
