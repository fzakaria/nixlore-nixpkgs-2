From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: fix setup failure due to duplicate key
Date: Sun, 30 Oct 2022 20:36:58 +0000
Message-ID: <198706.rc1008923122@nixpkgs.nixlore.dev>
In-Reply-To: <198706.patch.85657d78f1a7@nixpkgs.nixlore.dev>
References: <198706@nixpkgs.nixlore.dev> <198706.patch.85657d78f1a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198706#discussion_r1008923122
X-GitHub-Login: pennae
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

if `singleNode` is enabled by accident this will destroy a previous service configuration. we should not do that.
