From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Mon, 25 Jul 2022 14:07:44 +0000
Message-ID: <182206.rc928928255@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r928928255
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,174 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +
> +      environment = {
> +        # steamcmd uses $HOME/.local for temporary files
> +        HOME = varLibStateDir;
> +        saveDir = "./save-data";
> +        hostSettings = builtins.toJSON cfg.hostSettings;

that's not entirely what we meant. `pkgs.formats.json` has a `generate` that creates a formatted json file that can be used directly or piped through jq, no passing through env vars and running through `fromjson` necessary.
