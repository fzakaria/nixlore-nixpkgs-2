From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: M4i -> M5b
Date: Wed, 19 Jul 2023 12:21:31 +0000
Message-ID: <244225.rc1267996034@nixpkgs.nixlore.dev>
In-Reply-To: <244225.patch.daeb3028ccf4@nixpkgs.nixlore.dev>
References: <244225@nixpkgs.nixlore.dev> <244225.patch.daeb3028ccf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244225#discussion_r1267996034
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -1,23 +1,23 @@
>  { lib, stdenv, fetchurl, autoPatchelfHook
> -, ncurses5, zlib, gmp
> +, ncurses6, zlib, gmp

```suggestion
, ncurses, zlib, gmp
```

I prefer setting ncurses version in `pks/top-level/all-packages.nix` like this:

```
  unison-ucm = callPackage ../development/compilers/unison {
    ncurses = ncurses6;
  };
```

What do you think?
