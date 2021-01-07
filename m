From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Thu, 07 Jan 2021 03:20:32 +0000
Message-ID: <102341.rc553087380@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc547818839@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc547818839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r553087380
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
> @@ -73,13 +74,17 @@ in
> [...]
>  
> -    boot.kernelModules = [ "ashmem_linux" "binder_linux" ];
> -    boot.extraModulePackages = [ kernelPackages.anbox ];
> +    # Mainline ashmem/binder drivers not available as modules
> +    boot.kernelModules = optionals useAnboxModules [ "ashmem_linux" "binder_linux" ];
> +    boot.extraModulePackages = optional useAnboxModules kernelPackages.anbox;
>  
> -    services.udev.extraRules = ''

I can't recall but they either don't run or anbox works correctly with the default mode anyways.
