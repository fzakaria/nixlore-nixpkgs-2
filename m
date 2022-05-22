From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sun, 22 May 2022 16:41:39 +0000
Message-ID: <173949.rc878897075@nixpkgs.nixlore.dev>
In-Reply-To: <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r878897075
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -754,15 +754,27 @@ rec {
> [...]
> +      isNonZeroEmpty = match "[[:space:]]*" (lib.last strippedInput) == [];
> +      isZeroNonEmpty = head strippedInput != "";
> +      mayBeInt = fromJSON (lib.last strippedInput);
> +    in
> +      if isNonZeroEmpty && isZeroNonEmpty
> +      then 0
> +      else
> +      if isInt mayBeInt

```suggestion
      strippedInput = match "[[:space:]]*0*([[:digit:]]+)[[:space:]]*" str;
      isZero = (match "[[:space:]]*0+[[:space:]]*" str) == [];
      mayBeInt = fromJSON (lib.head strippedInput);
    in
      if isZero
      then 0
      else
      if strippedInput != null && isInt mayBeInt
```

I find this form makes it easier to read for someone who may not even be familiar with regex.
Since we do not support floating point JSON numbers, it is safe to just match against digit.

Also, ... I'm not totally sure if this function should strip spaces.
