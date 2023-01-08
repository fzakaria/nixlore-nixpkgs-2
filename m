From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Sun, 08 Jan 2023 23:56:50 +0000
Message-ID: <208747.rc1064223516@nixpkgs.nixlore.dev>
In-Reply-To: <208747.rc1064207990@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev> <208747.rc1064207990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#discussion_r1064223516
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -402,6 +402,139 @@ rec {
> [...]
> +        else if isBool x then
> +          bool ind x
> +        else if isInt x then
> +          num ind x
> +        else if isFloat x then
> +          num ind x
> +        else if isString x then
> +          if isNumber x then

> but do you really need multiple ways to write the same number?

Spec says there are a few scalar types and @anund previously said:
> [~](https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933727593) This [couldn't] currently generate valid config for the example. :(

Other then that `mk{Octal|…}` seems reasonable but annoying, _future note:_ make it return just a simple `{ _type = …; … }` attrset.

I'll get to this Eventually.
