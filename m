From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox-syncserver: init
Date: Thu, 11 Aug 2022 19:51:32 +0000
Message-ID: <176835.rc943871995@nixpkgs.nixlore.dev>
In-Reply-To: <176835.patch.bd1978e91177@nixpkgs.nixlore.dev>
References: <176835@nixpkgs.nixlore.dev> <176835.patch.bd1978e91177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176835#discussion_r943871995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -0,0 +1,339 @@
> [...]
> +        UMask = "0077";
> +      };
> +    };
> +
> +    systemd.services.firefox-syncserver-setup = lib.mkIf cfg.singleNode.enable {
> +      wantedBy = [ "firefox-syncserver.service" ];
> +      requires = [ "firefox-syncserver.service" ] ++ lib.optional dbIsLocal "mysql.service";
> +      after = [ "firefox-syncserver.service" ] ++ lib.optional dbIsLocal "mysql.service";

The ordering is a bit unclear to me. I would expect the setup service to run before the syncserver, given that it probably requires the database to be set up. But here you're making it run after syncserver. Doesn't that mess things up on first start?
