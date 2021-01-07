From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Thu, 07 Jan 2021 23:50:03 +0000
Message-ID: <108725.rc553659701@nixpkgs.nixlore.dev>
In-Reply-To: <108725.patch.af8abf141d84@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev> <108725.patch.af8abf141d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#discussion_r553659701
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/network/ath-user-regd.nix b/nixos/modules/hardware/network/ath-user-regd.nix
> @@ -0,0 +1,31 @@
> [...]
> +with lib;
> +let
> +  kernelVersion = config.boot.kernelPackages.kernel.version;
> +  linuxKernelMinVersion = "5.8";
> +  kernelPatch = pkgs.kernelPatches.ath_regd_optional // {
> +    extraConfig = ''
> +      ATH_USER_REGD y
> +    '';

Can you use `structuredExtraConfig` instead? Like this: https://github.com/NixOS/nixpkgs/blob/bf0589a3c5f049c2aafafcc0bd5d32119d00ddc2/pkgs/os-specific/linux/kernel/linux-rt-5.4.nix#L28-L36
