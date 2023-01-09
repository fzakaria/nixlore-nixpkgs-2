From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Mon, 09 Jan 2023 21:20:40 +0000
Message-ID: <208712.rc1065117756@nixpkgs.nixlore.dev>
In-Reply-To: <208712.rc1064215672@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.rc1064215672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1065117756
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +        cloudlog-setup-database = mkIf cfg.database.createLocally {
> +          description = "Set up cloudlog database";
> +          serviceConfig = {
> +            Type = "oneshot";
> +            RemainAfterExit = true;
> +          };
> +          wantedBy = [ "phpfpm-cloudlog.service" ];
> +          after = [ "mysql.service" ];

Cloudlog supports only MySQL.
