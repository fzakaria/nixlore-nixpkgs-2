From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 08 Dec 2022 09:13:47 +0000
Message-ID: <199363.rc1043101395@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1042808819@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1042808819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1043101395
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -294,7 +297,7 @@ rec {
>              introSpace = if multiline then "\n${indent}  " else " ";
>              outroSpace = if multiline then "\n${indent}" else " ";
>      in if   isInt      v then toString v
> -    else if isFloat    v then "~${toString v}"
> +    else if isFloat    v then toString v

`toJSON` does seem better. I think I switched to it at some point and then reverted it because `toJSON 1.0 == "1"`, which might be misleading for options that use `types.float` and not `types.number` (`builtins.isFloat 1 == false`).

I'm not sure which is worse: loss of precision under 1e-6 or type ambiguity?

Maybe we can use `toJSON` but add `.0` at the end if the string matches `-?[0-9]+`.
