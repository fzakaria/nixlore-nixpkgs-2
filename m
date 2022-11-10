From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: use LoadCredential to read secrets
Date: Thu, 10 Nov 2022 19:09:56 +0000
Message-ID: <152141.rc1019518863@nixpkgs.nixlore.dev>
In-Reply-To: <152141.rc1019491713@nixpkgs.nixlore.dev>
References: <152141@nixpkgs.nixlore.dev> <152141.rc1019491713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152141#discussion_r1019518863
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -606,6 +604,11 @@ in {
>          # "The files of the app [all apps in /var/lib/nextcloud/apps] were not replaced correctly"
>          # Restarting phpfpm on Nextcloud package update fixes these issues (but this is a workaround).
>          phpfpm-nextcloud.restartTriggers = [ cfg.package ];
> +        phpfpm-nextcloud.serviceConfig.LoadCredential = lib.flatten [

afair lib.optinonal false ... returns [] which are filtered out by flatten
