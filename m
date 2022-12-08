From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 08 Dec 2022 15:11:25 +0000
Message-ID: <199363.rc1043464458@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1042808819@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1042808819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1043464458
X-GitHub-Login: pennae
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

don't think type ambiguity is a problem since we show the types adjacent to values (except for complicated cases), where precision loss could badly mangle small values (of which we currently don't seem to have any in nixpkgs, but external modules may trip over that). munging the output of toJSON would be rather complicated since eg `1.0e9` is formatted as `1e+9`, which unfortunately doesn't parse at all in nix :sweat:
