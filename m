From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hardware: set enableRedistributableFirmware if enableAllFirmware is set
Date: Mon, 25 Apr 2022 08:53:47 +0000
Message-ID: <163014.rc857401325@nixpkgs.nixlore.dev>
In-Reply-To: <163014.patch.59406a58f10b@nixpkgs.nixlore.dev>
References: <163014@nixpkgs.nixlore.dev> <163014.patch.59406a58f10b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163014#discussion_r857401325
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -27,7 +27,7 @@ in {
>      };
>  
>      hardware.enableRedistributableFirmware = mkOption {
> -      default = false;
> +      default = config.hardware.enableAllFirmware;

```suggestion
      default = config.hardware.enableAllFirmware;
      defaultText = lib.literalExpression "config.hardware.enableAllFirmware";
```
