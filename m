From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Fri, 07 Jul 2023 04:46:08 +0000
Message-ID: <241562.rc1255240957@nixpkgs.nixlore.dev>
In-Reply-To: <241562.rc1252511073@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.rc1252511073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1255240957
X-GitHub-Login: jian-lin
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

Now I see that `database.uri` is special because `LEMMY_DATABASE_URL` will be set if `database.uri` is set.  I guess if `LEMMY_DATABASE_URL` is not set, database uri will be read from the config file.

> causes a is defined multiple times error

No error will be raised because they are merged by `recursiveUpdate`.

> database.uri is different since it does not set settings.database.uri

I am a bit confused.  What do you mean by "it does not set settings.database.uri"?
