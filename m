From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sun, 24 Oct 2021 10:49:08 +0000
Message-ID: <141240.rc735099268@nixpkgs.nixlore.dev>
In-Reply-To: <141240.rc734027081@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.rc734027081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r735099268
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -5,7 +5,14 @@ let
> [...]
>    legacyOptions = [ "rootpwFile" "suffix" "dataDir" "rootdn" "rootpw" ];
>    openldap = cfg.package;
> -  configDir = if cfg.configDir != null then cfg.configDir else "/etc/openldap/slapd.d";
> +  useDefaultConfDir = cfg.configDir == null;
> +  configDir = if cfg.configDir != null then cfg.configDir else "/var/lib/openldap/slapd.d";
> +
> +  dbSettings = filterAttrs (name: value: hasPrefix "olcDatabase=" name) cfg.settings.children;
> +  dataDirsMap = mapAttrs' (_: value: nameValuePair value.attrs.olcSuffix (removePrefix "/var/lib/openldap/" value.attrs.olcDbDirectory))

fixed
