From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Sun, 14 May 2023 19:48:35 +0000
Message-ID: <231684.rc1193199934@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1193199934
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,400 @@
> [...]
> +
> +          celery = {
> +            backend = mkOption {
> +              type = nullOr str;
> +              default = optionalString cfg.celery.enable "redis+socket://${config.services.redis.servers.pretalx.unixSocket}?virtual_host=1";
> +              defaultText = literalExpression ''
> +                optionalString cfg.celery.enable "redis+socket://''${config.services.redis.servers.pretalx.unixSocket}?virtual_host=0"
> +              '';

these don't match, the virtual_host parameter differs (same for broker)
