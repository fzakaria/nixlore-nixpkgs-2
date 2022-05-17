From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Tue, 17 May 2022 16:23:05 +0000
Message-ID: <140898.rc875025690@nixpkgs.nixlore.dev>
In-Reply-To: <140898.patch.206e9ef4bccc@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev> <140898.patch.206e9ef4bccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#discussion_r875025690
X-GitHub-Login: Ma27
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

I don't really understand why that's necessary: what's wrong with replacing the `/` in each location-definition with `${webrootOrSlash}`?

This just makes the diff unnecessarily hard to review and also makes it harder to understand why certain lines were changed in the future.
