From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Ensure no passwordFile if local db deployment
Date: Sun, 05 Dec 2021 14:01:05 +0000
Message-ID: <148613.rc762566670@nixpkgs.nixlore.dev>
In-Reply-To: <148613.rc762450431@nixpkgs.nixlore.dev>
References: <148613@nixpkgs.nixlore.dev> <148613.rc762450431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148613#discussion_r762566670
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -305,6 +305,9 @@ in
>        { assertion = cfg.database.createLocally -> cfg.database.user == user;
>          message = ''services.wordpress.sites."${hostName}".database.user must be ${user} if the database is to be automatically provisioned'';
>        }
> +      { assertion = db.createLocally -> db.passwordFile == null;

Would be cool, but someone who needs it should implement it in an other PR. The check implemented here is also present in the module bookstack and soon invoiceplane, so we would have some kind of feature parity.
