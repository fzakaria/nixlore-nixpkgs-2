From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: update mainProgram docs
Date: Fri, 04 Aug 2023 16:45:01 +0000
Message-ID: <247130.rc1284646475@nixpkgs.nixlore.dev>
In-Reply-To: <247130.rc1284574242@nixpkgs.nixlore.dev>
References: <247130@nixpkgs.nixlore.dev> <247130.rc1284574242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247130#discussion_r1284646475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -132,8 +132,7 @@ rec {
>          { shortName = licstr; }
>        );
>  
> -  /* Get the path to the main program of a derivation with either
> -     meta.mainProgram or pname or name
> +  /* Get the path to the main program of a derivation meta.mainProgram

```suggestion
  /* Get the path to the main program of a package based on meta.mainProgram
```

- added "based on"
- derivation -> package, because the builder is also a main program

Derivations are just how we build packages, and the attrset returned by `mkDerivation` is a representation of the package in context.
