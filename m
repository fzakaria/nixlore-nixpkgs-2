From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 23:28:21 +0000
Message-ID: <94610.rc471172755@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471172755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -24,20 +23,79 @@ let
> [...]
> +          LDIF files to include after the parent's attributes but before its children.
> +        '';
> +        };
> +      };
> +    in types.submodule { inherit options; };
> +
> +  valueToLdif = attr: values: let
> +    singleValueToLdif = value: if lib.isAttrs value then "${attr}:< file://${value.path}" else "${attr}: ${value}";

I wonder if that should remove trailing newlines from value?
I had some in my strings and in broke the object. Otherwise there could be a check that `value` does not ends with `\n`.
