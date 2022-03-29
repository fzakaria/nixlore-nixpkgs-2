From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add throwBool, reason, condition, path
Date: Tue, 29 Mar 2022 13:21:46 +0000
Message-ID: <166151.rc837468269@nixpkgs.nixlore.dev>
In-Reply-To: <166151.patch.45c75a4cde87@nixpkgs.nixlore.dev>
References: <166151@nixpkgs.nixlore.dev> <166151.patch.45c75a4cde87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166151#discussion_r837468269
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -27,57 +31,63 @@ let
> [...]
> -  "fetchpatch: cannot use excludes and includes simultaneously"
> -fetchurl ({
> -  postFetch = ''
> -    tmpfile="$TMPDIR/patch"
> +in let
> +  fetch = if !condition then ""
> +  else if builtins.isPath path then path
> +  else fetchurl ({

So it's not a fetcher anymore. It's a more general function that should have a general name.
When it's a patch from file, you could still return a package-like object that contains the added metadata.
