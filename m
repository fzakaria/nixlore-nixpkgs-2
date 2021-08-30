From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rabbitmq: add manager plugin option
Date: Mon, 30 Aug 2021 07:59:57 +0000
Message-ID: <136143.rc698277110@nixpkgs.nixlore.dev>
In-Reply-To: <136143.rc698246195@nixpkgs.nixlore.dev>
References: <136143@nixpkgs.nixlore.dev> <136143.rc698246195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136143#discussion_r698277110
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
> @@ -178,9 +204,9 @@ in {
>          RABBITMQ_CONFIG_FILE = config_file;
>          RABBITMQ_PLUGINS_DIR = concatStringsSep ":" cfg.pluginDirs;
>          RABBITMQ_ENABLED_PLUGINS_FILE = pkgs.writeText "enabled_plugins" ''
> -          [ ${concatStringsSep "," cfg.plugins} ].
> +          [ ${concatStringsSep "," (cfg.plugins ++ optional cfg.managementPlugin.enable "rabbitmq_management")} ].

Ah sorry, I meant [`services.rabbitmq.plugins`](https://search.nixos.org/options?channel=21.05&show=services.rabbitmq.plugins&from=0&size=50&sort=relevance&type=packages&query=rabbitmq).
