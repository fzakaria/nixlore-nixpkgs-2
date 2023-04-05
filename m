From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 18:57:03 +0000
Message-ID: <224848.rc1158902060@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.13c41f4d4e41@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.13c41f4d4e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158902060
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -48,6 +55,20 @@ with lib;
> [...]
> +      cuda.enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Enable CUDA plugin.";
> +      };
> +      cuda.archectictures = mkOption {
> +        type = types.listOf types.int;
> +        default = [ 30 35 60 70 75 80 ];

`cudaPackages.cudaFlags.cudaCapabilities` is our way of having nixpkgs-global "default capabilities" that users can override. I know, a bit mouthful, but it is what it is for now. Also, we probably don't want this in the nixos module option, but just in the `xmrig-cuda` derivation
