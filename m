From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Fri, 08 Jan 2021 01:22:49 +0000
Message-ID: <108725.rc553687278@nixpkgs.nixlore.dev>
In-Reply-To: <108725.rc553659701@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev> <108725.rc553659701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#discussion_r553687278
X-GitHub-Login: veehaitch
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

Thanks for your comment! Your example, however, refers to a derivation of an entire kernel rather than an implementation of a mere patch. Therefore, I'm not sure how to adopt this approach. At least, [according to the documentation](https://github.com/NixOS/nixpkgs/blob/bf0589a3c5f049c2aafafcc0bd5d32119d00ddc2/doc/builders/packages/linux.section.md), a `kernelPatch` doesn't have an attribute `structuredExtraConfig`. Could you elaborate please?
