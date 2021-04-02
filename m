From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Fri, 02 Apr 2021 12:01:50 +0000
Message-ID: <116074.rc606206066@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc605839562@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc605839562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r606206066
X-GitHub-Login: talyz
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

Indeed, that's what I wanted to begin with, but at the time it felt a bit out of scope for this. I can look into it now, though - it would be a much nicer solution.
