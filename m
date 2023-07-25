From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fanout: init fanout oneshot module
Date: Tue, 25 Jul 2023 00:45:40 +0000
Message-ID: <245246.rc1272884723@nixpkgs.nixlore.dev>
In-Reply-To: <245246.patch.1f222c38d442@nixpkgs.nixlore.dev>
References: <245246@nixpkgs.nixlore.dev> <245246.patch.1f222c38d442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245246#discussion_r1272884723
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fanout.nix b/nixos/modules/config/fanout.nix
> @@ -0,0 +1,50 @@
> [...]
> +      type = types.int;
> +      default = 16384;
> +      description = "Size of /dev/fanout buffer in bytes";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    boot.extraModulePackages = with config.boot.kernelPackages; [ fanout.out ];

```suggestion
    boot.extraModulePackages = [ config.boot.kernelPackages.fanout.out ];
```
