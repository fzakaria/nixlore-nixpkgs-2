From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Finally remove extraConfig
Date: Fri, 14 Apr 2023 13:47:32 +0000
Message-ID: <226141.rc1166858100@nixpkgs.nixlore.dev>
In-Reply-To: <226141.patch.cc55cd6ab74b@nixpkgs.nixlore.dev>
References: <226141@nixpkgs.nixlore.dev> <226141.patch.cc55cd6ab74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226141#discussion_r1166858100
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -112,38 +113,67 @@ let
> [...]
> -            ++ (optional (config.extraConfig != null) ''
> -              services.dokuwiki.sites.${name}.extraConfig is deprecated and will be removed in the future.
> -              Please pass structured settings to services.dokuwiki.sites.${name}.settings instead.
> -            '')
> -          ;
> +        (mkRenamed [ "aclUse" ] [ "settings" "useacl" ])
> +        (mkRenamed [ "superUser" ] [ "settings" "superuser" ])
> +        (mkRenamed [ "disableActions" ] [ "settings"  "disableactions" ])

Is there any reason to not keep the `camelCase`?
