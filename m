From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Sat, 08 Jul 2023 00:07:26 +0000
Message-ID: <241562.rc1256635742@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252511073@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252511073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1256635742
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

> No error will be raised because they are merged by recursiveUpdate.

`recursiveUpdate` only merges the defaults and secrets, which are then assigned to `services.lemmy.settings`.
If a user sets `services.lemmy.settings.setup.admin_password` and `services.lemmy.adminPasswordFile` it will cause an error since both assign something different to `services.lemmy.settings.setup.admin_password`.

> I am a bit confused. What do you mean by "it does not set settings.database.uri"?

Setting `database.uri` to `...` does not set `settings.database.uri` to `...` since it just configures an env variable, allowing users to configure an env variable and a settings entry containing possibly different values.
