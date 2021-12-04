From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:48:13 +0000
Message-ID: <148541.rc762433512@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762430821@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762430821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762433512
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +          User = "asf";
> +          Group = "asf";
> +          WorkingDirectory = cfg.dataDir;
> +          Type = "simple";
> +          ExecStart =
> +            "${cfg.package}/bin/ArchiSteamFarm --path ${cfg.dataDir} --process-required --no-restart --service ";
> +
> +          # mostly copied from the default systemd service

This comment was only valid if we used `systemd` templates and you explained we aren't so this comment can be disregarded anyways. Thanks for explaining!
