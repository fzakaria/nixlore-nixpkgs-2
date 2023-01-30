From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Mon, 30 Jan 2023 00:44:38 +0000
Message-ID: <211783.rc1090092842@nixpkgs.nixlore.dev>
In-Reply-To: <211783.rc1090028650@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev> <211783.rc1090028650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#discussion_r1090092842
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

They use `or null` since that is the no-op value for those attrs, an empty list would mean that nothing is allowed in the output.

Agreed for the other point though, we should not add the attributes if they were not present to begin with. I'll push a fix for that tomorrow.
