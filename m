From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 13 Sep 2020 21:27:04 +0000
Message-ID: <94610.rc487579397@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471172755@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471172755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r487579397
X-GitHub-Login: kwohlfahrt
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

For now, I'm going to leave this up to users to manage I think. I have added support for specifying base64 values.

I have addressed the newline case, by replacing `\n` with `\n<space>`, which evaluates to `<space>` in the attribute. This does stop newlines in values from breaking the LDIF, but might cause surprises? I don't think many values are whitespace-sensitive.
