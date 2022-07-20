From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Wed, 20 Jul 2022 14:22:05 +0000
Message-ID: <182206.rc925670830@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r925670830
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,171 @@
> [...]
> +          builtins.toJSON (cfg.hostSettings // {
> +            Port = cfg.port;
> +            QueryPort = cfg.queryPort;
> +          })
> +        }' | ${pkgs.jq}/bin/jq ".Password = \"$password\"" > $saveDir/Settings/ServerHostSettings.json
> +        echo '${
> +          builtins.toJSON cfg.gameSettings
> +        }' | ${pkgs.jq}/bin/jq > $saveDir/Settings/ServerGameSettings.json

jq has access to the environment (`$ENV`), that'd be much better suited here
