From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings/toShellVars: handle derivations as strings
Date: Sat, 07 May 2022 14:56:32 +0000
Message-ID: <171946.rc867361172@nixpkgs.nixlore.dev>
In-Reply-To: <171946.rc867346887@nixpkgs.nixlore.dev>
References: <171946@nixpkgs.nixlore.dev> <171946.rc867346887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171946#discussion_r867361172
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -356,7 +356,7 @@ rec {
>    */
>    toShellVar = name: value:
>      lib.throwIfNot (isValidPosixName name) "toShellVar: ${name} is not a valid shell variable name" (
> -    if isAttrs value then
> +    if isAttrs value && ! isCoercibleToString value then

I did change the next sentence. I think it's just the right amount of implicit: the intent is that strings are mapped to regular variables, and, as a side-note, things that should obviously be treated as strings are treated as strings. Mentioning string-coercible attrsets feels heavy and impedes readability IMO.

:+1: for singular
