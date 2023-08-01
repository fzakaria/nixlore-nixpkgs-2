From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 01 Aug 2023 16:31:53 +0000
Message-ID: <245322.rc1280888269@nixpkgs.nixlore.dev>
In-Reply-To: <245322.patch.9bf0eac7ba23@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.patch.9bf0eac7ba23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1280888269
X-GitHub-Login: Artturin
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

I don't understand why this is desirable.

So far we have been trying to deprecate the various `stdenv.is*` in favor of the more accurate `stdenv.*Platform.is`.
