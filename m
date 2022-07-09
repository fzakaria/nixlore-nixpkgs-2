From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sat, 09 Jul 2022 10:47:53 +0000
Message-ID: <173949.rc917253949@nixpkgs.nixlore.dev>
In-Reply-To: <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r917253949
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -745,24 +745,89 @@ rec {
> [...]
> +      # digits after that, and finally match any trailing whitespace.
> +      strippedInput = match "[[:space:]]*0*([[:digit:]]+)[[:space:]]*" str;
> +
> +      # RegEx: Match any leading whitespace, at least one '0', and any trailing whitespace.
> +      isZero = match "[[:space:]]*0+[[:space:]]*" str == [];
> +
> +      # Attempt to parse input
> +      parsedInput = fromJSON (elemAt strippedInput 0);

```suggestion
      parsedInput = fromJSON (head strippedInput);
```
