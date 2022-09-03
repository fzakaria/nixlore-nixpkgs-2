From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Sat, 03 Sep 2022 19:13:38 +0000
Message-ID: <189075.rc962192999@nixpkgs.nixlore.dev>
In-Reply-To: <189075.rc962191843@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev> <189075.rc962191843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#discussion_r962192999
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -40,6 +40,22 @@ with lib;
> [...]
> +        defaultText = literalExpression ''
> +          lib.last (builtins.split "\\." (
> +            builtins.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] config.i18n.defaultLocale
> +          ))
> +        '';
> +        example = "UTF-8";
> +        description = lib.mdDoc ''
> +          The default character set.

The description is now set to

```markdown
The default character set. Only set this if {option}`i18n.defaultLocale` does not contain a character set.
```
