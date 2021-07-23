From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 23 Jul 2021 14:27:54 +0000
Message-ID: <119638.rc675607848@nixpkgs.nixlore.dev>
In-Reply-To: <119638.rc675471687@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.rc675471687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r675607848
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -547,21 +560,32 @@ in {
>              ''}
>  
>              ln -sf ${cfg.package}/apps ${cfg.home}/
> +            rm -rf ${cfg.home}/nix-apps
> +            mkdir -p ${cfg.home}/nix-apps

Because store-apps is there. To me (personally) it did not make sense to put the apps in the datadir because they are not really data (to me). My Nextcloud is in an ephemeral container so with datadir I can wipe everything except the data on every update. Where do you think the apps should go @Ma27 ?
