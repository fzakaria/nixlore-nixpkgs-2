From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sun, 18 Dec 2022 14:01:16 +0000
Message-ID: <201780.rc1051608788@nixpkgs.nixlore.dev>
In-Reply-To: <201780.rc1050234856@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.rc1050234856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1051608788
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

yeah… I sort of already feared something like this might be an issue. Thanks for reminding me about it.

I'll try to think of a solution. We could maybe take the nextcloud config parameters from `services.nextcloud.config.db*` add them to the environment of the notify push service. That should work.

This whole issue exists, because we use actual php code (the `nix_read_secret` function), while the rust code just uses the `nextcloud_config_parser` rust crate, which doesn't actually evaluate php code, but just parses the file somehow.
