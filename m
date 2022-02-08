From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Tue, 08 Feb 2022 21:00:33 +0000
Message-ID: <158034.rc802053990@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r802053990
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,50 @@
> [...]
> +      default = {
> +        WORDLIST = [ "${pkgs.scowl}/share/dict/words.txt" ];
> +      };
> +
> +      defaultText = literalExpression ''{
> +        WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
> +      };
> +      '';

```suggestion
      defaultText = literalExpression ''
        {
          WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
        }
      '';
```
leading common whitespace is removed in `''`-quoted strings, but this one has none. the string as written looks like this when printed:
```
{
        WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
      };
```
which isn't usually the intention. the same goes for other `''` strings in this module.

here the trailing `;` is also misplaced here since it's not a part of the expression, rather it's part of an attribute binding.
