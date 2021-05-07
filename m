From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: allow list of strings in top-level settings option type
Date: Fri, 07 May 2021 10:06:47 +0000
Message-ID: <121927.rc628088646@nixpkgs.nixlore.dev>
In-Reply-To: <121927.patch.0340cd2abe6f@nixpkgs.nixlore.dev>
References: <121927@nixpkgs.nixlore.dev> <121927.patch.0340cd2abe6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121927#discussion_r628088646
X-GitHub-Login: roberth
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

```suggestion
            settingsType = oneOf [ str (attrsOf validSettingsTypes) ];
```

`string` is a deprecated type.
