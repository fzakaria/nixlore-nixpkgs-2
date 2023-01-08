From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Sun, 08 Jan 2023 21:55:05 +0000
Message-ID: <208747.rc1064207990@nixpkgs.nixlore.dev>
In-Reply-To: <208747.patch.f9ec1b38740f@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev> <208747.patch.f9ec1b38740f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#discussion_r1064207990
X-GitHub-Login: roberth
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

Please don't assign meaning without context. Such assumptions are likely to lead to bugs.

```
"12A" -> "12A"
"12B" -> "12B"
...
"12L" -> 12
```

This is not how Nix works. Strings are strings. If you want a number, you write a number, or call a function that returns one.

Instead, you could represent these special with special wrappers instead `mkOctal`, etc, but do you really need multiple ways to write the same number?
