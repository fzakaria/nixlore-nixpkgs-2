From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdcard: make firmware partition offset configurable
Date: Fri, 25 Jun 2021 18:22:10 +0000
Message-ID: <128082.rc658956699@nixpkgs.nixlore.dev>
In-Reply-To: <128082.patch.1db54a5522a2@nixpkgs.nixlore.dev>
References: <128082@nixpkgs.nixlore.dev> <128082.patch.1db54a5522a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128082#discussion_r658956699
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -55,6 +55,15 @@ in
> [...]
>      };
>  
> +    firmwarePartitionOffset = mkOption {
> +      type = types.int;
> +      default = 8;
> +      description = ''
> +        Gap in front of the /boot/firmware partition, in megabytes.
> +        Can be extended to make more space for boards requiring to dd u-boot SPL before actual partitions.

```suggestion
        Can be increased to make more space for boards requiring to dd u-boot SPL before actual partitions.
        
        Unless you are building your own images pre-configured with an installed U-Boot, you can instead opt to delete the existing `FIRMWARE` partition, which is used **only** for the Raspberry Pi family of hardware.
```
