From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Thu, 19 Oct 2023 14:58:20 +0000
Message-ID: <255715.rc1365695713@nixpkgs.nixlore.dev>
In-Reply-To: <255715.patch.8e18ff0c2418@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev> <255715.patch.8e18ff0c2418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#discussion_r1365695713
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lanraragi.nix b/nixos/modules/services/web-apps/lanraragi.nix
> @@ -0,0 +1,97 @@
> [...]
> +    services.redis.servers.lanraragi = {
> +      enable = true;
> +      port = cfg.redis.port;
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
> +    ];

Maybe you could create `StateDirectory` if `dataDir` hasn't been changed from it's default, and rather let the user make sure that the directory exists if they need to change it?
