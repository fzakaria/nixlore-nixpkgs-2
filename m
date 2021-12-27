From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless-ng: use own redis instance
Date: Mon, 27 Dec 2021 12:26:02 +0000
Message-ID: <151812.rc775478143@nixpkgs.nixlore.dev>
In-Reply-To: <151812.patch.08a454873718@nixpkgs.nixlore.dev>
References: <151812@nixpkgs.nixlore.dev> <151812.patch.08a454873718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151812#discussion_r775478143
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -30,7 +36,7 @@ let
>        "-/etc/hosts"
>        "-/etc/localtime"
>        "-/run/postgresql"
> -    ];
> +    ] ++ (optional (!hasCustomRedis) config.services.redis.servers.paperless.unixSocket);

The test fails for me with this line (`nix-build -A paperless-ng.tests`).
Changing the added path to `"-/run/redis-paperless"` made it work for me.
