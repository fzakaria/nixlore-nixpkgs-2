From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 17 Aug 2020 21:05:26 +0000
Message-ID: <94610.rc471774738@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471774738
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -24,20 +23,79 @@ let
> [...]
> +          description = ''
> +            A path containing the LDAP attribute. This is included at run-time, so
> +            is recommended for storing secrets.
> +          '';
> +        };
> +      };
> +    });
> +  in types.either singleLdapValueType (types.listOf singleLdapValueType);

You can change this to `types.coercedTo singleLdapValueType singleton (types.listOf singleLdapValueType)`, then any non-list definitions are automatically converted to a single-entry list.
