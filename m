From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Sat, 16 Oct 2021 16:07:43 +0000
Message-ID: <125451.rc730281372@nixpkgs.nixlore.dev>
In-Reply-To: <125451.patch.28b9bb540873@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.patch.28b9bb540873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r730281372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -346,6 +346,21 @@ in {
> [...]
> +      CONFIG_USB_EHCI_GENERIC=y
> +      CONFIG_USB_XHCI_HCD=y
> +    '';
> +    extraPatches = [
> +      ./0001-pxe_utils-Fix-arguments-to-x86-zboot.patch
> +    ];
> +    extraMeta.platforms = ["i686-linux" "x86_64-linux"];
> +    filesToInstall = ["u-boot.rom"];

```suggestion
    extraMeta.platforms = [ "i686-linux" "x86_64-linux" ];
    filesToInstall = [ "u-boot.rom" ];
```
