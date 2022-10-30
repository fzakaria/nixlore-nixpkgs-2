From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox-syncserver: fix setup failure due to duplicate key
Date: Sun, 30 Oct 2022 20:33:49 +0000
Message-ID: <198706.rc1008922628@nixpkgs.nixlore.dev>
In-Reply-To: <198706.patch.85657d78f1a7@nixpkgs.nixlore.dev>
References: <198706@nixpkgs.nixlore.dev> <198706.patch.85657d78f1a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198706#discussion_r1008922628
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -32,6 +32,44 @@ let
> [...]
> +            INSERT INTO `services` (`id`, `service`, `pattern`)
> +              VALUES (1, 'sync-1.5', '{node}/1.5/{uid}')
> +              ON DUPLICATE KEY UPDATE service='sync-1.5', pattern='{node}/1.5/{uid}';
> +            INSERT INTO `nodes` (`id`, `service`, `node`, `available`, `current_load`,
> +                                 `capacity`, `downed`, `backoff`)
> +              VALUES (1, 1, '${cfg.singleNode.url}', ${toString cfg.singleNode.capacity},
> +              0, ${toString cfg.singleNode.capacity}, 0, 0)
> +              ON DUPLICATE KEY UPDATE node = '${cfg.singleNode.url}', available=${toString cfg.singleNode.capacity}, capacity=${toString cfg.singleNode.capacity};

`available` should not be reset like that to not disrupt capcity accounting. previously we reset only `capacity`, which is a configurable parameter and isn't changed by the daemon
