From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Thu, 15 Dec 2022 22:28:03 +0000
Message-ID: <201780.rc1050198946@nixpkgs.nixlore.dev>
In-Reply-To: <201780.rc1050195279@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.rc1050195279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1050198946
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.nextcloud-notify_push = let
> +      nextcloudUrl = "http${lib.optionalString config.services.nextcloud.https "s"}://${config.services.nextcloud.hostName}";
> +    in {
> +      description = "Push daemon for Nextcloud clients";
> +      documentation = [ "https://github.com/nextcloud/notify_push" ];
> +      after = [ "network.target" "postgresql.service" "nextcloud-setup.service" "phpfpm-nextcloud.service" ];

~~should not, but afaik we have to depend on a redis dont we?~~
edit: nvm the notify_push does handle that quite okayish by printing an error and trying to connect until redis is available.
