From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Thu, 01 Apr 2021 17:48:27 +0000
Message-ID: <116074.rc605839562@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.642854055c43@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.642854055c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r605839562
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,1079 @@
> [...]
> +      };
> +    };
> +
> +    services.nginx = lib.mkIf cfg.nginx.enable {
> +      enable = true;
> +      package = cfg.nginx.package.override {
> +        modules = cfg.nginx.package.modules ++ [ pkgs.nginxModules.brotli ];
> +      };

This globally sets `services.nginx.package` (and exposes an option for it too). Is there a way we can expose which nginx modules are enabled in the nginx module, and just have this module configuring that?
