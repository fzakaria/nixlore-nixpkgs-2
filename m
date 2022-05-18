From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Wed, 18 May 2022 14:06:43 +0000
Message-ID: <140898.rc875944068@nixpkgs.nixlore.dev>
In-Reply-To: <140898.rc875025690@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev> <140898.rc875025690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#discussion_r875944068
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

`${webrootOrSlash}` doesn't have a trailing slash when a subdir of the webroot is defined.
I know that nginx sometimes behaves weirdly with trailing slash in locations.
I just tried to stick to https://docs.nextcloud.com/server/latest/admin_manual/installation/nginx.html#nextcloud-in-a-subdir-of-the-nginx-webroot as much as possible.
