From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sun, 22 May 2022 21:03:04 +0000
Message-ID: <173949.rc878925473@nixpkgs.nixlore.dev>
In-Reply-To: <173949.rc878897075@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.rc878897075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r878925473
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

> I suspect if we want to make the variant in the PR easier to read, it'd be preferable to just leave a comment above it as a hint to the reader

I like this (regex is always daunting). The approach you take is a matter of preference. Still, I think the test for zero should be simplified as a single regex test instead of chaining the result

> The reason I matched against .* instead of digits is because that allows fromJSON to do the error handling instead which changes the behavior of toInt as little as necessary.

That makes sense. The only thing though is that you need to be careful with how you strip the zeros. For example, as it currently is, the string "000     123" gets parsed as 123 (which I think is undesirable).

> If we want to make the code surrounding the match a little easier, it may be more intuitive to use elemAt instead of head and last.

I like this.

> As for the spaces being stripped, thats because that's the behavior that the function currently has. 

Sorry, I didnt know that.
