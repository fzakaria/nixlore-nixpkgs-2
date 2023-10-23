From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Mon, 23 Oct 2023 20:28:57 +0000
Message-ID: <255715.rc1369232706@nixpkgs.nixlore.dev>
In-Reply-To: <255715.rc1365695713@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev> <255715.rc1365695713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#discussion_r1369232706
X-GitHub-Login: TomaSajt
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

I removed the ability to have a custom dataDir, as I am not sure how to do this with DynamicUser. (also, it's not that important IMO)
