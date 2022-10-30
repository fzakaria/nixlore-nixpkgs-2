From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: fix setup failure due to duplicate key
Date: Sun, 30 Oct 2022 21:09:09 +0000
Message-ID: <198706.rc1008926743@nixpkgs.nixlore.dev>
In-Reply-To: <198706.rc1008923122@nixpkgs.nixlore.dev>
References: <198706@nixpkgs.nixlore.dev> <198706.rc1008923122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198706#discussion_r1008926743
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

well that's exactly what I expect of a declarative configuration, tbh.
