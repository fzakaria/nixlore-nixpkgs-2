From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zram: use nixos/zram-generator as backing implementation
Date: Wed, 23 Aug 2023 22:50:56 +0000
Message-ID: <248855.rc1303618773@nixpkgs.nixlore.dev>
In-Reply-To: <248855.patch.e2689c1c98c1@nixpkgs.nixlore.dev>
References: <248855@nixpkgs.nixlore.dev> <248855.patch.e2689c1c98c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248855#discussion_r1303618773
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/zram-generator.nix b/nixos/modules/services/system/zram-generator.nix
> @@ -0,0 +1,42 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    system.requiredKernelConfig = with config.lib.kernelConfig; [
> +      (isModule "ZRAM")
> +    ];
> +
> +    # Disabling this for the moment, as it would create and mkswap devices twice,
> +    # once in stage 2 boot, and again when the zram-reloader service starts.
> +    # boot.kernelModules = [ "zram" ];

This comment should probably go, since we haven't had a zram-reloader service at all since the introduction of zram-generator.
