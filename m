From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:18:51 +0000
Message-ID: <224881.rc1257500526@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257500526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-adminlte.nix b/nixos/modules/services/web-apps/pihole-adminlte.nix
> @@ -0,0 +1,127 @@
> [...]
> +          fastcgi_param SERVER_NAME $host;
> +          fastcgi_pass unix:${config.services.phpfpm.pools.pihole.socket};
> +          fastcgi_intercept_errors on;
> +          fastcgi_request_buffering off;
> +        '';
> +        "= /favicon.ico".extraConfig = "access_log off; log_not_found off;";
> +        "~ /\\.".extraConfig = "access_log off; log_not_found off; deny all;";
> +        "~ ~$ ".extraConfig = "access_log off; log_not_found off; deny all;";

Why do we turn off logging here?
