From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr, ilmbase: Fix compilation on non-glibc.
Date: Mon, 10 Aug 2020 18:05:32 +0000
Message-ID: <94205.rc468084655@nixpkgs.nixlore.dev>
In-Reply-To: <94205.patch.d9393731e616@nixpkgs.nixlore.dev>
References: <94205@nixpkgs.nixlore.dev> <94205.patch.d9393731e616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94205#discussion_r468084655
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
> @@ -4,10 +4,24 @@
> [...]
>  , libtool
>  }:
> +
> +let
> +  non_glibc_fpstate_patch =
> +    # Fix ilmbase/openexr using glibc-only fpstate.
> +    # Found via https://git.alpinelinux.org/aports/tree/community/openexr/10-musl-_fpstate.patch?id=80d9611b7b8e406a554c6f511137e03ff26acbae,
> +    # TODO Remove when https://github.com/AcademySoftwareFoundation/openexr/pull/798 is merged and available.

This looks to be merged now.
