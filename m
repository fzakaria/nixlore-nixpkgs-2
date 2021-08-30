From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rabbitmq: add manager plugin option
Date: Mon, 30 Aug 2021 07:42:25 +0000
Message-ID: <136143.rc698265613@nixpkgs.nixlore.dev>
In-Reply-To: <136143.rc698246195@nixpkgs.nixlore.dev>
References: <136143@nixpkgs.nixlore.dev> <136143.rc698246195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136143#discussion_r698265613
X-GitHub-Login: happysalada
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

Thank you for the review!

I'm not sure what you mean here.
There is no systemd.services.rabbitmq.plugins
The plugins is an option coming from the configuration. I thought about adding it to default, however, somebody adding plugins would override the default. I'm open to changing this, I just don't see how.
