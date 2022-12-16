From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Fri, 16 Dec 2022 00:39:46 +0000
Message-ID: <201780.rc1050265272@nixpkgs.nixlore.dev>
In-Reply-To: <201780.rc1050195279@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.rc1050195279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1050265272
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

Currently we dont have any support for setting up the redis in the nextcloud module. So a user has to do that by hand and so one can name it randomly. 
As long as we dont add an option to this module to name the redis servers name or add the redis part in the nextcloud module, i dont see how we could predict the redis name thus we do not know how the systemd unit is called.
