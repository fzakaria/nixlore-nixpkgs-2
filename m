From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 11 Apr 2022 17:25:11 +0000
Message-ID: <119132.rc847570744@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc847241203@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc847241203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r847570744
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -7,17 +7,17 @@
>  , git
>  , cmake
>  , nixosTests
> +, srcOverride ? null

@erictapen we could definitely I guess, or we could create a root package set behind `mobilizon` such that `mobilizon.frontend` exist. I'm not sure what's the smartest thing to do.
The issue with top-level is that it pollutes a bit and really few or no one is going to use the frontend in a standalone expr.

Whereas having a proper package set to enclose the namespace makes it still easy to override the drv properly.

Otherwise, a technique I have been using a lot is to have a second level of function:
```
{ cmake, nixosTests, ... }:
let mkMobilizonFinalPackage = { frontend, ... }: mkDerivation { ... }; in (mkMobilizonFinalPackage { defaults }) // { passthru = { inherit mkMobilizonFinalPackage; }; }
```

I do not recommend it as it has very poor semantics wrt to override/etc.
