From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless-ng: use own redis instance
Date: Mon, 27 Dec 2021 14:56:56 +0000
Message-ID: <151812.rc775531509@nixpkgs.nixlore.dev>
In-Reply-To: <151812.patch.08a454873718@nixpkgs.nixlore.dev>
References: <151812@nixpkgs.nixlore.dev> <151812.patch.08a454873718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151812#discussion_r775531509
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -298,6 +309,7 @@ in
>          group = defaultUser;
>          uid = config.ids.uids.paperless;
>          home = cfg.dataDir;
> +        extraGroups = [ config.services.redis.servers.paperless-ng.user ];

Just tried it out locally, where I run paperless as my user, so I can copy files into the consumption directory, so this line didn’t get applied.

What do you think of adding the group as `SupplementaryGroups = [ config.services.redis.servers.paperless-ng.user ];` to the systemd services instead of here?
