From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add user/group & dataDir options
Date: Tue, 10 May 2022 09:26:35 +0000
Message-ID: <172246.rc869022050@nixpkgs.nixlore.dev>
In-Reply-To: <172246.patch.62c28a1a8d0c@nixpkgs.nixlore.dev>
References: <172246@nixpkgs.nixlore.dev> <172246.patch.62c28a1a8d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172246#discussion_r869022050
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -37,5 +60,17 @@ in
> [...]
> +        group = cfg.group;
> +        home = cfg.dataDir;
> +        uid = config.ids.uids.prowlarr;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "prowlarr") {
> +      prowlarr.gid = config.ids.gids.prowlarr;

same as uid, shouldn't the id be added to the mapping first?
