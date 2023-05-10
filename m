From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Wed, 10 May 2023 08:16:34 +0000
Message-ID: <230550.rc1189524850@nixpkgs.nixlore.dev>
In-Reply-To: <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1189524850
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -0,0 +1,100 @@
> [...]
> +        description = lib.mdDoc "Settings to merge with the default configuration";
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.harmonia.settings = builtins.mapAttrs (_: v: lib.mkDefault v) {
> +      bind = "[::]:5000";

Do you need to specify the default explicitly? Will they not be used without setting s config file?
