From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Thu, 06 Jul 2023 02:14:34 +0000
Message-ID: <241562.rc1253839016@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252511073@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252511073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1253839016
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

Normally they are not needed since setting secret files causes `{ _secret = ... }`  to be assigned to the setting which causes a `is defined multiple times` error if the user assigned something different.
`database.uri` is different since it does not set `settings.database.uri` which means it is possible to to assign different things.
The `hasAttrByPath` check can be removed.
