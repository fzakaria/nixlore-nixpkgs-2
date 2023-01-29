From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Sun, 29 Jan 2023 18:35:12 +0000
Message-ID: <211783.rc1090030647@nixpkgs.nixlore.dev>
In-Reply-To: <211783.rc1090028650@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev> <211783.rc1090028650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#discussion_r1090030647
X-GitHub-Login: Artturin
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

Hmm yes this introduces the attrs to all derivations

```
nix-repl> bash.allowedRe
bash.allowedReferences
bash.allowedRequisites
nix-repl> bash.disallowedRe
bash.disallowedReferences
bash.disallowedRequisites
```

Also why do the allowed ref use or null
