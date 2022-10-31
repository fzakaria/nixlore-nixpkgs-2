From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: fix setup failure due to duplicate key
Date: Mon, 31 Oct 2022 13:26:33 +0000
Message-ID: <198706.rc1009417183@nixpkgs.nixlore.dev>
In-Reply-To: <198706.rc1008923122@nixpkgs.nixlore.dev>
References: <198706@nixpkgs.nixlore.dev> <198706.rc1008923122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198706#discussion_r1009417183
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -32,6 +32,44 @@ let
> [...]
> +
> +        update_config() {
> +          mysql ${cfg.database.name} <<"EOF"
> +            BEGIN;
> +
> +            INSERT INTO `services` (`id`, `service`, `pattern`)
> +              VALUES (1, 'sync-1.5', '{node}/1.5/{uid}')
> +              ON DUPLICATE KEY UPDATE service='sync-1.5', pattern='{node}/1.5/{uid}';

being declarative and only supporting the easy case are two independent things. Making the single node case properly declarative does not prevent us from generalizing later to several nodes, nor for interested users to still use this module for a declarative+several nodes use cases. So this approach looks more robust to me (it solves an issue I experienced) and still flexible (people with complex needs can disable singleNode and do whatever) while respecting the intuition that a setting in my configuration is enforced declaratively.
