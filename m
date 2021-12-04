From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Ensure no passwordFile if local db deployment
Date: Sat, 04 Dec 2021 18:02:30 +0000
Message-ID: <148613.rc762450431@nixpkgs.nixlore.dev>
In-Reply-To: <148613.patch.26bb65aafb38@nixpkgs.nixlore.dev>
References: <148613@nixpkgs.nixlore.dev> <148613.patch.26bb65aafb38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148613#discussion_r762450431
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -305,6 +305,9 @@ in
>        { assertion = cfg.database.createLocally -> cfg.database.user == user;
>          message = ''services.wordpress.sites."${hostName}".database.user must be ${user} if the database is to be automatically provisioned'';
>        }
> +      { assertion = db.createLocally -> db.passwordFile == null;

would need to look at the code but wouldn't it be possible to support that? I don't know if it's worth it though
