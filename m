From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 17 Aug 2020 13:00:59 +0000
Message-ID: <94610.rc471461941@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471172755@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471172755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471461941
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

> Continuation Line - A line that begins with a SPACE denotes that the characters following the space are part of the previous line.

Based on this, would replacing all newlines with newline + space be reasonable? This does not preserve the newline in the LDAP value, which may be surprising.

To have a value containing a newline (or other special characters), the user will have to base64-encode the value, I have added another type to allow the user to provide this. Alternatively, we could base64-encode all values - this would be safe, but make the generated `.ldif` much harder to read.
