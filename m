From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-php-fpm-exporter: init at 2.2.0
Date: Wed, 28 Jun 2023 19:47:16 +0000
Message-ID: <240394.rc1245685954@nixpkgs.nixlore.dev>
In-Reply-To: <240394.patch.1a821e7bf525@nixpkgs.nixlore.dev>
References: <240394@nixpkgs.nixlore.dev> <240394.patch.1a821e7bf525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240394#discussion_r1245685954
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix b/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix
> @@ -0,0 +1,63 @@
> [...]
> +    };
> +  };
> +
> +  serviceOpts = {
> +    serviceConfig = {
> +      EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +      ExecStart = ''
> +        ${pkgs.prometheus-php-fpm-exporter}/bin/php-fpm_exporter server \

How about using `${lib.getExe cfg.package}`, add a `package` cfg option and add a `mainProgram` meta attribute in `pkgs/servers/monitoring/prometheus/php-fpm-exporter.nix` ?
