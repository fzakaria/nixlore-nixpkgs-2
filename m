From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 19:46:38 +0000
Message-ID: <161084.rc1117968364@nixpkgs.nixlore.dev>
In-Reply-To: <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117968364
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -107,17 +110,20 @@ rec {
> [...]
> +     To include extra information in the description, pass `extraDescription`.
> +     You can also pass an `example` value, either a literal string or an attribute path.
> 
>       You can omit the default path if the name of the option is also attribute path in nixpkgs.
> -
> -     Type: mkPackageOption :: pkgs -> string -> { default :: [string]; example :: null | string | [string]; } -> option
> +     If the package's name is the end of its attribute path, you can pass an attribute path as the name to use it as the default path.
> +     Otherwise, a list passed as the name is the same as the last string in it.

we don't follow this text. is this sufficiently equivalent?

> The second argument may be either a string or a list of strings. It provides the display name of the package in the description of the generated option (using only the last element if the passed value is a list) and serves as the fallback value for the `default` argument.

> To include extra information in the description, pass `extraDescription` to append arbitrary text to the generated description.
You can also pass an `example` value, either a literal string or an attribute path.

> The `default` argument can be omitted if the provided `name` is an attribute of `pkgs` (if `name` is a string) or a valid attribute path in `pkgs` (if `name` is a list).

`option-declarations.section.md` seems to have the same text.
