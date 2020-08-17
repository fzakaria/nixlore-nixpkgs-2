From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 17 Aug 2020 20:14:57 +0000
Message-ID: <94610.rc471750363@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471172755@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471172755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471750363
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

Maybe base64 encode if it contains characters that could break encoding otherwise? However there is no builtin for base64 as far as I can tell. Maybe it could be dumped as json and than a script in some scripting language could do the actual encoding.
