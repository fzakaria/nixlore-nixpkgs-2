From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Fri, 23 Oct 2020 16:30:16 +0000
Message-ID: <101454.rc511002366@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r511002366
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/hardkernel-firmware.nix b/pkgs/misc/uboot/hardkernel-firmware.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    filesToInstall = [
> +      "build/scp_task/bl301.bin" "fip/fip_create" "fip/gxb/aml_encrypt_gxb"
> +      "fip/gxb/bl30.bin" "fip/gxb/bl31.bin" "fip/gxb/bl2.package"
> +      "sd_fuse/sd_fusing.sh" "sd_fuse/bl1.bin.hardkernel"
> +    ];
> +
> +    extraMeta.platforms = [ "aarch64-linux" ];

For this to be accurate, we need to not install the x86_64 binaries (which aren't needed as we have open source alternatives).
