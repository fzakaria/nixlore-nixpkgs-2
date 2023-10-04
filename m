From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Wed, 04 Oct 2023 21:04:29 +0000
Message-ID: <259056.rc1346462966@nixpkgs.nixlore.dev>
In-Reply-To: <259056.rc1346455355@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev> <259056.rc1346455355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#discussion_r1346462966
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -71,7 +71,8 @@ let
>      ProtectHostname = true;
>      # Would re-mount paths ignored by temporary root
>      #ProtectSystem = "strict";
> -    ProtectControlGroups = true;
> +    # Broke with systemd 254
> +    #ProtectControlGroups = true;

Do you have an opinion whether to use `ProtectSystem="strict"` with `ReadWritePaths=` or just `ProtectSystem = true`?
