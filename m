From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygobject: don't propagate cairo dev dependencies
Date: Fri, 01 Sep 2023 11:17:24 +0000
Message-ID: <252613.rc1312901853@nixpkgs.nixlore.dev>
In-Reply-To: <252613.rc1312206126@nixpkgs.nixlore.dev>
References: <252613@nixpkgs.nixlore.dev> <252613.rc1312206126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252613#discussion_r1312901853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -42,15 +42,15 @@ buildPythonPackage rec {
> [...]
>      glib
>    ] ++ lib.optionals stdenv.isDarwin [
>      ncurses
>    ];
>  
>    propagatedBuildInputs = [
>      pycairo
> -    cairo

> This would be better

We can't change every usage of pygobject, that does not scale.

> Are you sure this will not break stuff like pkg-config lookup?

No, but building up to emote worked, so it can't be that bad.

> Or whatever was the reason for this propagation.

I think it was a mistake from 8 years ago when people inputs where not that clearly defined.

> pycairo itself should propagate cairo

that doesn't solve the problem, it just gets moved to another package

---

I am not sure what meld has to do with this. It should be a consumer like any other program and we should solve this at a level where we can just ignore specific programs.
