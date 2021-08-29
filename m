From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 29 Aug 2021 15:42:40 +0000
Message-ID: <136039.rc698034089@nixpkgs.nixlore.dev>
In-Reply-To: <136039.patch.3d79c9250aad@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.patch.3d79c9250aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r698034089
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -0,0 +1,75 @@
> [...]
> +      allowedTCPPorts = [ 9696 ];
> +    };
> +
> +    users.users = mkIf (cfg.user == "prowlarr") {
> +      prowlarr = {
> +        group = cfg.group;
> +        home = cfg.dataDir;
> +        uid = config.ids.uids.prowlarr;

Please use `isSystemUser` instead. https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md for details.
