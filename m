From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Mon, 30 Jan 2023 16:59:24 +0000
Message-ID: <211783.rc1090898847@nixpkgs.nixlore.dev>
In-Reply-To: <211783.rc1090028650@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev> <211783.rc1090028650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#discussion_r1090898847
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -439,6 +446,28 @@ else let
> [...]
> +      disallowedReferences =
> +        map unsafeDerivationToUntrackedOutpath (attrs.disallowedReferences or [ ]);
> +      disallowedRequisites =
> +        map unsafeDerivationToUntrackedOutpath (attrs.disallowedRequisites or [ ]);
> +      allowedReferences =
> +        lib.mapNullable unsafeDerivationToUntrackedOutpath (attrs.allowedReferences or null);
> +      allowedRequisites =
> +        lib.mapNullable unsafeDerivationToUntrackedOutpath (attrs.allowedRequisites or null);

I pushed an update to fix this and to include the insights on the outPath in the comment.
