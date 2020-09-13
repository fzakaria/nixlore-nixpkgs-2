From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 13 Sep 2020 14:08:26 +0000
Message-ID: <94610.rc487534000@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471774738@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471774738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r487534000
X-GitHub-Login: kwohlfahrt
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

This does not work, I get the error: `error: value is a list while a string was expected, at /home/kai/Documents/code/nixpkgs/lib/attrsets.nix:222:5`.

I think it's to do with the fact that `coercedTo` doesn't work with submodules, even though the fact that wrapping in `types.either` stops the assertion from triggering:

```
      assert lib.assertMsg (coercedType.getSubModules == null)
        "coercedTo: coercedType must not have submodules (it’s a ${
          coercedType.description})";
```
