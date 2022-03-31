From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Always sanitize derivation name
Date: Thu, 31 Mar 2022 16:01:28 +0000
Message-ID: <166383.rc839780341@nixpkgs.nixlore.dev>
In-Reply-To: <166383.patch.fffabe7500e9@nixpkgs.nixlore.dev>
References: <166383@nixpkgs.nixlore.dev> <166383.patch.fffabe7500e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166383#discussion_r839780341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -756,7 +756,14 @@ rec {
>         sanitizeDerivationName pkgs.hello
>         => "-nix-store-2g75chlbpxlrqn15zlby2dfh8hr9qwbk-hello-2.10"
>    */
> -  sanitizeDerivationName = string: lib.pipe string [
> +  sanitizeDerivationName =
> +  let okRegex = match "^[[:alnum:]+_?=-][[:alnum:]+-._?=]*$";

This regex has a mistake in it! Check this out:
```
nix-repl> strings.sanitizeDerivationName "a,"    
"a,"
```
Whereas before this PR:
```
nix-repl> strings.sanitizeDerivationName "a,"    
"a-"
```
Expand for spoilers why this happens (and the solution):
For the regex engine Nix is using, `-` in brackets has a different meaning depending on whether it's first/last or in the middle:
- If `-` occurs in the middle, like in `[[:alnum:]+-._?=]`, then it means the ascii range from the preceding to the succeeding character, which in this case is from `+` to `.`, which notably includes `+`, `,`, `-` and `.`!
- If `-` occurs at the beginning or the end, like in `[[:alnum:]+_?=-]`, then it means only `-` itself

So to fix this, the `-` needs to be moved to e.g. the end of the second `[]`
