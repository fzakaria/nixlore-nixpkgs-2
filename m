From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 11:49:07 +0000
Message-ID: <243169.rc1417159932@nixpkgs.nixlore.dev>
In-Reply-To: <243169.r1767350722@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.r1767350722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417159932
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5.nix b/nixos/modules/security/krb5.nix
> @@ -0,0 +1,153 @@
> [...]
> +  inherit (lib) concatMapStringsSep concatStringsSep isAttrs isInt isList
> +    isString literalExpression mapAttrsToList mdDoc mkEnableOption mkIf
> +    mkOption mkOrder mkRemovedOptionModule types;
> +  inherit (lib.types) attrsOf bool either int lines listOf oneOf str;
> +
> +  prefixStringLines = prefix: str:
> +    concatMapStringsSep "\n" (line: prefix + line) (lib.splitString "\n" str);
> +  indent = prefixStringLines "  ";

`prefixStringLines` isn't used anywhere else, so I think it's an unnecessary generalization, and creates more noise than value.

```suggestion
  indent = str: concatMapStringsSep "\n" (line: "  " + line) (lib.splitString "\n" str)
```
