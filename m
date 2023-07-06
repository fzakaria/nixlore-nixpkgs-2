From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Thu, 06 Jul 2023 01:46:12 +0000
Message-ID: <241562.rc1253823759@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252503724@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252503724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1253823759
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -200,16 +227,19 @@ in
>            assertion = (!(hasAttrByPath ["federation"] cfg.settings)) && (!(hasAttrByPath ["federation" "enabled"] cfg.settings));
>            message = "`services.lemmy.settings.federation` was removed in 0.17.0 and no longer has any effect";
>          }
> +        {
> +          assertion = cfg.database.uriFile != null -> cfg.database.uri == null && !cfg.database.createLocally && hasAttrByPath [ "database" "uri" "_secret" ] cfg.settings;

I think it is since it can cause `LEMMY_DATABASE_URL` to be set in the service.
