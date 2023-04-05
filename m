From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 05 Apr 2023 22:37:10 +0000
Message-ID: <210423.rc1159091016@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1159091016
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -100,6 +103,54 @@ let
> [...]
> +        deconPath2 = deconstructPath path2;
> +      in
> +        assert assertMsg
> +        (deconPath1.root == deconPath2.root) ''
> +          ${context}: Filesystem roots must be the same for both paths, but paths with different roots were given:
> +              first argument: "${toString path1}" (root "${toString deconPath1.root}")
> +              second argument: "${toString path2}" (root "${toString deconPath2.root}")'';
> +        f deconPath1 deconPath2;

This is way too clever to be maintainable.

Every day it looks more like what you actually want to implement is error tracing and type checking at the Nix language level.

Apparently what we really need here is
1. generic type assertions, this seems reasonable to extract into a helper function
2. the root check, but there is no reason to hard-code it to be about pairs of paths

   actually it's specific enough to duplicate it across the two functions, as it was originally.
