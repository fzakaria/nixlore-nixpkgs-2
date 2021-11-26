From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: enable kernel psi interface if required
Date: Fri, 26 Nov 2021 21:32:44 +0000
Message-ID: <147365.rc757698862@nixpkgs.nixlore.dev>
In-Reply-To: <147365.patch.64a0cf0df2ad@nixpkgs.nixlore.dev>
References: <147365@nixpkgs.nixlore.dev> <147365.patch.64a0cf0df2ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147365#discussion_r757698862
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
> @@ -36,6 +36,10 @@ in {
>        (isEnabled "ASHMEM")
>      ];
>  
> +    boot.kernelParams = mkIf
> +      (config.lib.kernelConfig.isEnabled "CONFIG_PSI_DEFAULT_DISABLED")
> +      [ "psi=1" ];
> +

Reading the kernelConfig is not always possible.[citation needed]

It might be preferable to always add `psi=1` when waydroid is enabled.

This is because `psi=1` would be a no=op if the feature is not enabled in the kernel. If it is ***not** default disabled*, it would be a no-op too I presume.
