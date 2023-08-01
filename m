From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 01 Aug 2023 18:13:09 +0000
Message-ID: <245322.rc1280986430@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1280888269@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1280888269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1280986430
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -164,6 +164,11 @@ let
>  
>        inherit cc hasCC;
>  
> +      isAvailable = pkg:
> +        lib.meta.checkAvailability buildPlatform  pkg.meta.availability.build &&
> +        lib.meta.checkAvailability hostPlatform   pkg.meta.availability.host &&
> +        lib.meta.checkAvailability targetPlatform pkg.meta.availability.target;

Note the `&&` in the code above.

> I don't understand why this is desirable.

Because availability isn't a function of *just* the `hostPlatform` (or *just* the `buildPlatform`, or *just* the `targetPlatform`).  You need all three in order to decide.

Perhaps a more-perfect solution would be to have `stdenv.platform.{build,host,target}` and then add `stdenv.platform.isAvailable`.  That would place `isAvailable` the smallest attrset containing all the needed information.  @Artturin, would this resolve your concern?
