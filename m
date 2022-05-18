From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Wed, 18 May 2022 14:24:06 +0000
Message-ID: <140898.rc875965195@nixpkgs.nixlore.dev>
In-Reply-To: <140898.rc875025690@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev> <140898.rc875025690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#discussion_r875965195
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -935,71 +943,93 @@ in {
> [...]
> -            return 404;
> -          '';
> -          "~ ^/(?:\\.(?!well-known)|autotest|occ|issue|indie|db_|console)".extraConfig = ''
> -            return 404;
> -          '';
> -          "~ ^\\/(?:index|remote|public|cron|core\\/ajax\\/update|status|ocs\\/v[12]|updater\\/.+|oc[ms]-provider\\/.+|.+\\/richdocumentscode\\/proxy)\\.php(?:$|\\/)" = {
> -            priority = 500;
> +          "^~ ${webrootOrSlash}" = {

the problem comes down to making the configuration work wether the `overwriteWebroot` option is defined or not.
I don't think it's a good solution, but we could keep the current nginx configuration, write a new one for the `overwriteWebroot` option and split between the two cases. But that implies maintaining essentialy the same configuration twice.
