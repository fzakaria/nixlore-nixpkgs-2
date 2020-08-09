From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 09 Aug 2020 10:24:59 +0000
Message-ID: <94610.rc467565490@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc467559557@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc467559557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r467565490
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +351,156 @@ in
> [...]
> +    in (optional (cfg.extraConfig != "" || cfg.extraDatabaseConfig != "") ''
> +      The options `extraConfig` and `extraDatabaseConfig` of `services.openldap`
> +      are deprecated. This is due to the deprecation of `slapd.conf`
> +      upstream. Please migrate to `services.openldap.settings`.
> +
> +      You can run:
> +        slapcat -F ${configDir} -n0 -H 'ldap:///???(!(objectClass=olcSchemaConfig))'
> +      to print your current configuration in LDIF format, which should be straightforward

Yes, the URL format is `ldap://<host>:<port>/<dn>?<attributes>?<scope>?<filter>`, and we only apply the `filter` component.
