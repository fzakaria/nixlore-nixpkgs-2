From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: fix start with latest systemd
Date: Wed, 04 Oct 2023 21:12:07 +0000
Message-ID: <259056.rc1346472246@nixpkgs.nixlore.dev>
In-Reply-To: <259056.rc1346455355@nixpkgs.nixlore.dev>
References: <259056@nixpkgs.nixlore.dev> <259056.rc1346455355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259056#discussion_r1346472246
X-GitHub-Login: andir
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

I think we can (as much as we can) stick with `ProtectSystem=strict` and provide the `ReadWritePaths` (or the bind equivalent) as much as possible. Not defining every path and letting systemd take care of the "system protection" (in the case of `ProtectSystem`) is likely the better way going forward. It is more upgradeable in terms of security settings than what we've done with defining e.g. `/` as `ro` etc..
