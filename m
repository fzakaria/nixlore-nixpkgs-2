From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: allow list of strings in top-level settings option type
Date: Sat, 08 May 2021 17:55:41 +0000
Message-ID: <121927.rc628778116@nixpkgs.nixlore.dev>
In-Reply-To: <121927.rc628088646@nixpkgs.nixlore.dev>
References: <121927@nixpkgs.nixlore.dev> <121927.rc628088646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121927#discussion_r628778116
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -102,8 +102,8 @@ in {
>            freeformType = let
>              validSettingsPrimitiveTypes = oneOf [ int str bool float ];
>              validSettingsTypes = oneOf [ validSettingsPrimitiveTypes (listOf validSettingsPrimitiveTypes) ];
> -            settingsType = (attrsOf validSettingsTypes);
> -          in attrsOf (oneOf [ string settingsType (listOf settingsType) ])
> +            settingsType = oneOf [ string (attrsOf validSettingsTypes) ];

Fixed the deprecated `string` type. Sorry about that.
