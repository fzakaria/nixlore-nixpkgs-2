From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Tue, 03 Oct 2023 20:23:59 +0000
Message-ID: <258834.rc1344695220@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#discussion_r1344695220
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/bit-representation.nix b/lib/bit-representation.nix
> @@ -0,0 +1,106 @@
> [...]
> +  */
> +  parseStringRepresentation =
> +    # Character mapping to be used
> +    mapping:
> +    # String representation to be converted
> +    repr:
> +  let
> +    errInvalidChar = throw "invalid symbol in '${reprLower}', all valid symbols in this mapping: ${lib.concatStringsSep ", " (lib.attrNames mapping)}";

```suggestion
    throwInvalidChar = throw "invalid symbol in '${reprLower}', all valid symbols in this mapping: ${lib.concatStringsSep ", " (lib.attrNames mapping)}";
```
