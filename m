From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Fri, 05 Aug 2022 17:03:22 +0000
Message-ID: <182206.rc939003045@nixpkgs.nixlore.dev>
In-Reply-To: <182206.rc928928255@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.rc928928255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r939003045
X-GitHub-Login: timhae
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

I hope I got it right this time..
