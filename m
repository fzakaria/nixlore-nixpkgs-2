From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 12 Jul 2020 17:05:41 +0000
Message-ID: <89572.rc453340327@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r453340327
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,116 @@ let
> [...]
> -  '';
> +  settingsSubmodule = let
> +    validSettingsPrimitiveTypes = with types; oneOf [ int str bool float ];
> +    validSettingsTypes = with types; oneOf [ validSettingsPrimitiveTypes (listOf validSettingsPrimitiveTypes) ];
> +    settingsType = with types; attrsOf validSettingsTypes
> +      // { description = ''
> +            unbound.conf configuration type. The format consist of an attribute
> +            set of settings. Each settings can be either one value of a list of

> Each settings can be either one value of a list of

`s/of/or/`
