From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sat, 09 Jul 2022 10:26:29 +0000
Message-ID: <173949.rc917252291@nixpkgs.nixlore.dev>
In-Reply-To: <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r917252291
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -745,24 +745,89 @@ rec {
> [...]
> +      # after, and finally match any trailing whitespace.
> +      isLeadingZero = match "[[:space:]]*0[[:digit:]]+[[:space:]]*" str == [];
> +
> +      # Attempt to parse input
> +      parsedInput = fromJSON (elemAt strippedInput 0);
> +    in
> +      if isLeadingZero
> +      then throw "Ambiguity in interpretation of ${str} between octal and zero padded integer."

```suggestion
      then throw "toInt: ambiguity in interpretation of ${lib.strings.escapeNixString str} between octal and zero padded integer."
```
