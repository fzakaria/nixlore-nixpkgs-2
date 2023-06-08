From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 08 Jun 2023 01:01:52 +0000
Message-ID: <236295.rc1222332976@nixpkgs.nixlore.dev>
In-Reply-To: <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1222332976
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -149,10 +167,9 @@ in
> [...]
>  
>          environment = {
> -          LEMMY_CONFIG_LOCATION = "/run/lemmy/config.hjson";
> -
> -          # Verify how this is used, and don't put the password in the nix store
> -          LEMMY_DATABASE_URL = with cfg.settings.database;"postgres:///${database}?host=${host}";
> +          LEMMY_CONFIG_LOCATION = "${settingsFormat.generate "config.hjson" cfg.settings}";
> +        } // optionalAttrs (cfg.database.uri != null) {

Rather than a merge, maybe that environment variable can be out behind a mkIf, they are functionally similar, but the mkIf is a little clearer IMO
