From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sun, 22 May 2022 20:40:39 +0000
Message-ID: <173949.rc878922900@nixpkgs.nixlore.dev>
In-Reply-To: <173949.rc878897075@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.rc878897075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r878922900
X-GitHub-Login: OneDeuxTriSeiGo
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

I find the proposed regex to be somewhat harder to read (comparatively it's noisier and harder to reason about). I suspect if we want to make the variant in the PR easier to read, it'd be preferable to just leave a comment above it as a hint to the reader. Example: 

```
      # Match leading whitespace, capture zero padding if present in group 0, 
      # and capture the rest of the input in group 1. 
      strippedInput = match "[[:space:]]*(0*)(.*)" str;
```

The reason I matched against `.*` instead of digits is because that allows `fromJSON` to do the error handling instead which changes the behavior of `toInt` as little as necessary.

Additionally I think it'd be preferable to do as few regex match operations as possible to reduce the potential performance overhead of adding this change to an otherwise fairly common operation.

If we want to make the code surrounding the match a little easier, it may be more intuitive to use `elemAt` instead of `head` and `last`.

---

As for the spaces being stripped, thats because that's the behavior that the function currently has. Spaces are only handled in the regex because there's not a good way of continuing to support conversion of strings with spaces other than this.
