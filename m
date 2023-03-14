From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:19:00 +0000
Message-ID: <221204.rc1136282735@nixpkgs.nixlore.dev>
In-Reply-To: <221204.rc1136265279@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.rc1136265279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136282735
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -205,7 +205,12 @@ rec {
> [...]
>         => "/a/b/c/"
>    */
> -  normalizePath = s: (builtins.foldl' (x: y: if y == "/" && hasSuffix "/" x then x else x+y) "" (stringToCharacters s));
> +  normalizePath = s:
> +    if isPath s then throw ''
> +      lib.strings.normalizePath: The argument (${toString s}) is not a string but a path, which is not supported.
> +          Values of the path data type are always normalised in Nix, there's no need to do that manually.
> +          To normalise subpaths when working with path data types, please use `lib.path.subpath.normalise`.''

A path in the data type listing for Nix: https://nixos.org/manual/nix/stable/language/values.html?type-path#type-path

I find just "Paths are always normalised in Nix" a bit too confusing, given that we can have paths in strings too.
