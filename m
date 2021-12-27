From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless-ng: use own redis instance
Date: Mon, 27 Dec 2021 13:36:38 +0000
Message-ID: <151812.rc775502126@nixpkgs.nixlore.dev>
In-Reply-To: <151812.rc775478143@nixpkgs.nixlore.dev>
References: <151812@nixpkgs.nixlore.dev> <151812.rc775478143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151812#discussion_r775502126
X-GitHub-Login: alarsyo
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

Thanks! Fixed by adding `after = [ "redis-paperless-ng.service" ];`, which I think is a cleaner fix since the server could still fail if it doesn't find the redis socket when starting
