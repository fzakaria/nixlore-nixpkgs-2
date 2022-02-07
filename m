From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 07:51:53 +0000
Message-ID: <158034.rc800386935@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800386935
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +        defaultText = literalExpression ''[
> +          {
> +            envVar = "WORDLIST";
> +            source = "''${pkgs.scowl}/share/dict/words.txt";
> +          }
> +        ];
> +        '';

```suggestion
        defaultText = literalExpression ''
          [
            {
              envVar = "WORDLIST";
              source = "''${pkgs.scowl}/share/dict/words.txt";
            }
          ];
        '';
```
otherwise common indentation will not be stripped because there it's determined to be 0 spaces long
