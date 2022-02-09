From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Wed, 09 Feb 2022 18:15:38 +0000
Message-ID: <158034.rc802959027@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r802959027
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,52 @@
> [...]
> +        example = literalExpression ''
> +          {
> +            WORDLIST = [ "''${pkgs.scowl}/share/dict/words.txt" ];
> +            AUGMENTED_WORDLIST = [
> +              "''${pkgs.scowl}/share/dict/words.txt"
> +              "''${pkgs.scowl}/share/dict/words.variants.txt"
> +              "''${pkgs.writeText "extra-words" (lib.concatStringsSep "\n" [ "desynchronization" "oobleck" ""])}"
> +              # Final empty string to get a trailing newline, important for composing multiple lists.

```suggestion
              (builtins.toFile "extra-words" ''
                desynchronization
                oobleck
              '')
```
