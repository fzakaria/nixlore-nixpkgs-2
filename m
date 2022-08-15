From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: init at 0.8.9
Date: Mon, 15 Aug 2022 16:14:35 +0000
Message-ID: <186669.rc945914509@nixpkgs.nixlore.dev>
In-Reply-To: <186669.patch.5fcdceb0b2ed@nixpkgs.nixlore.dev>
References: <186669@nixpkgs.nixlore.dev> <186669.patch.5fcdceb0b2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186669#discussion_r945914509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -0,0 +1,64 @@
> [...]
> +      default = pkgs.netbird;
> +      defaultText = literalExpression "pkgs.netbird";
> +      description = "The package to use for netbird";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;

We should add an assert or something to fail if the kernel is older, should we?
