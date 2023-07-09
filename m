From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:18:26 +0000
Message-ID: <224881.rc1257500459@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257500459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-adminlte.nix b/nixos/modules/services/web-apps/pihole-adminlte.nix
> @@ -0,0 +1,127 @@
> [...]
> +        "~ ~$ ".extraConfig = "access_log off; log_not_found off; deny all;";
> +      };
> +      extraConfig = ''
> +        add_header X-Pi-hole "The Pi-hole Web interface is working!";
> +        add_header X-Frame-Options "SAMEORIGIN";
> +        add_header X-XSS-Protection "0";
> +        add_header X-Content-Type-Options "nosniff";
> +        add_header Content-Security-Policy "default-src 'self' 'unsafe-inline';";

Setting default-srv self is fine but unsafe-inline should be moved to style or js
