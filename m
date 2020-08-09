From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 09 Aug 2020 09:25:00 +0000
Message-ID: <94610.rc467559557@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r467559557
X-GitHub-Login: Mic92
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

Just to make sure the `???` are part of the query not meant to be replaced?

```suggestion
      on the same host to print your current configuration in LDIF format, which should be straightforward
```
