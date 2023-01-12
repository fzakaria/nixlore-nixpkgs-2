From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Thu, 12 Jan 2023 22:29:49 +0000
Message-ID: <208712.rc1068733066@nixpkgs.nixlore.dev>
In-Reply-To: <208712.rc1064215776@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.rc1064215776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1068733066
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +            RemainAfterExit = true;
> +          };
> +          wantedBy = [ "phpfpm-cloudlog.service" ];
> +          after = [ "mysql.service" ];
> +          script = let
> +            mysql = "${config.services.mysql.package}/bin/mysql";
> +          in ''
> +            if [ $(echo "show tables;" | ${mysql} ${cfg.database.name} | grep options | wc -l) -eq 0 ]; then

Now using `.dbexists` under `cfg.dataDir`.
