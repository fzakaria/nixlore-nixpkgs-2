From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 18 Oct 2022 17:36:22 +0000
Message-ID: <191665.rc998528033@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#discussion_r998528033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/secureboot.nix b/nixos/tests/secureboot.nix
> @@ -0,0 +1,42 @@
> [...]
> +      useBootLoader = true;
> +      useEFIBoot = true;
> +      useSecureBoot = true;
> +      efi.systemManagementModeEnforcement = false; # Investigate why it breaks everything.
> +    };
> +    boot.loader.systemd-boot.enable = true;
> +    boot.loader.efi.canTouchEfiVariables = true;
> +    environment.systemPackages = [ pkgs.efibootmgr pkgs.sbsigntool pkgs.sbctl ];

```suggestion
    environment.systemPackages = with pkgs; [ efibootmgr sbsigntool sbctl ];
```
