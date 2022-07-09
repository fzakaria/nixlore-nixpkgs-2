From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sat, 09 Jul 2022 10:39:22 +0000
Message-ID: <173949.rc917253272@nixpkgs.nixlore.dev>
In-Reply-To: <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r917253272
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -745,24 +745,89 @@ rec {
> [...]
> +    in
> +      # Value is zero
> +      if isZero
> +      then 0
> +      else
> +      if strippedInput != null && isInt parsedInput
> +      then parsedInput
> +      else throw "Could not convert ${str} to int.";

```suggestion
      else throw "Could not convert ${lib.strings.escapeNixString str} to int.";
```
