From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 27 Sep 2020 22:25:37 +0000
Message-ID: <94610.rc495623558@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471779471@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471779471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r495623558
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +356,156 @@ in
> [...]
> +        slapcat -F ${configDir} -n0 -H 'ldap:///???(!(objectClass=olcSchemaConfig))'
> +      on the same host to print your current configuration in LDIF format,
> +      which should be straightforward to convert into Nix settings.
> +    '') ++ (flatten (map (args@{old, new, ...}: lib.optional ((lib.hasAttr old cfg) && (lib.getAttr old cfg) != null) ''
> +      The attribute `services.openldap.${old}` is deprecated. Please set it to
> +      `null` and use the following option instead:
> +
> +        services.openldap.settings.${new} = ${args.newValue or (

Done. This has made the module considerably simpler, though the warnings are IMO not as detailed on how to fix the situation.
