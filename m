From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox-syncserver: init
Date: Thu, 11 Aug 2022 20:20:08 +0000
Message-ID: <176835.rc943907650@nixpkgs.nixlore.dev>
In-Reply-To: <176835.rc943871995@nixpkgs.nixlore.dev>
References: <176835@nixpkgs.nixlore.dev> <176835.rc943871995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176835#discussion_r943907650
X-GitHub-Login: pennae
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

this is a bit of a chicken-and-egg problem. we need to start syncserver to have it run its migrations, otherwise the tables we write to won't exist. the configuration we write isn't needed to start the server (and restarting it isn't required after writing it). this config only affects how the token server assigns users to storage nodes, and the config is queries each time a new user is seen.
