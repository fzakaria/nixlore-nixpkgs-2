From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 13:06:37 +0000
Message-ID: <241973.rc1320767122@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320723510@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320723510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320767122
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -346,8 +490,8 @@ in {
>  
>              log_config = mkOption {
>                type = types.path;
> -              default = ./synapse-log_config.yaml;
> -              defaultText = lib.literalExpression "nixos/modules/services/matrix/synapse-log_config.yaml";
> +              default = genLogConfigFile "synapse";

That's a good idea! We'd have to special-case this option during config file generation though to allow this as currently the config file is basically just `(pkgs.format.yaml {}).generate "homeserver.yaml" config.services.matrix-synapse.settings`. Do you think this would be worth it?
