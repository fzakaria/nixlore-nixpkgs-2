From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Tue, 30 Mar 2021 13:45:39 +0000
Message-ID: <101454.rc604110746@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r604110746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/hardkernel-firmware.nix b/pkgs/misc/uboot/hardkernel-firmware.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +      substituteInPlace ./arch/arm/cpu/armv8/gxb/firmware/scp_task/Makefile \
> +        --replace "CROSS_COMPILE" "CROSS_COMPILE_32"
> +    '';
> +
> +    filesToInstall = [
> +      "build/scp_task/bl301.bin" "fip/gxb/bl30.bin" "fip/gxb/bl2.package"
> +      "sd_fuse/sd_fusing.sh" "sd_fuse/bl1.bin.hardkernel"

```suggestion
      "build/scp_task/bl301.bin"
      "fip/gxb/bl30.bin"
      "fip/gxb/bl2.package"
      "sd_fuse/sd_fusing.sh"
      "sd_fuse/bl1.bin.hardkernel"
```
