From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Finally remove extraConfig
Date: Fri, 14 Apr 2023 16:27:48 +0000
Message-ID: <226141.rc1167049239@nixpkgs.nixlore.dev>
In-Reply-To: <226141.rc1166858100@nixpkgs.nixlore.dev>
References: <226141@nixpkgs.nixlore.dev> <226141.rc1166858100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226141#discussion_r1167049239
X-GitHub-Login: e1mo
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

These options were removed/renamed in #208299 with the migration to only use structured settings (in line with [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)). I kept them as a rename for backwards-compatibility (only updated it with the new function for showing the full path) with the intent of leaving it there until at least 23.11 to not break anything we don't need to.
