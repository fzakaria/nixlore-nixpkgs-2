From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sun, 25 Dec 2022 21:55:59 +0000
Message-ID: <201780.rc1057001878@nixpkgs.nixlore.dev>
In-Reply-To: <201780.rc1050234856@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.rc1050234856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1057001878
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,57 @@
> [...]
> +        SOCKET_PATH = cfg.socketPath;
> +        LOG = cfg.logLevel;
> +      };
> +      postStart = ''
> +        ${config.services.nextcloud.occ}/bin/nextcloud-occ notify_push:setup ${nextcloudUrl}/push
> +      '';
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/notify_push --glob-config ${config.services.nextcloud.datadir}/config/config.php";

Ah, `sqlx`. That probably helps me, yes. I think, I saw some `sqlite:` urls that didn't contain `//`, so I got confused.

I'll think about it some more and maybe ask some people for ideas.

I'd at least like to support mariadb with passwort auth, because that's what I deploy.
