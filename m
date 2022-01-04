From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless-ng: use own redis instance
Date: Tue, 04 Jan 2022 16:27:02 +0000
Message-ID: <151812.rc778216706@nixpkgs.nixlore.dev>
In-Reply-To: <151812.rc775531509@nixpkgs.nixlore.dev>
References: <151812@nixpkgs.nixlore.dev> <151812.rc775531509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151812#discussion_r778216706
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -298,6 +309,7 @@ in
>          group = defaultUser;
>          uid = config.ids.uids.paperless;
>          home = cfg.dataDir;
> +        extraGroups = [ config.services.redis.servers.paperless-ng.user ];

I agree, this should set `SupplementaryGroups` instead. @alarsyo, could you fix this?
