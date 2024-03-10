From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 10 Mar 2024 20:44:39 +0000
Message-ID: <178717.rc1518978226@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1518978226
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -815,6 +815,36 @@ rec {
> [...]
> +        # Use string interpolation instead of `toString`
> +        # to interpolate path values and path-like expressions.
> +        (lib.unique (builtins.sort builtins.lessThan (map (p: "${p}") paths)))
> +      ) + "\n");
> +    in
> +    # Get the referenecs of pathListFile, but
> +    # remove the line containing the path to pathListFile
> +    (writeReferencesToFile pathListFile).overrideAttrs (previousAttrs: {

I've recently learned, that `exportReferencesGraph` offers a much cleaner interface when you use `__structuredAttrs = true`: https://github.com/NixOS/nixpkgs/blob/c2e4139f043eb5d1f0f679288ec965fe1c0688cf/pkgs/build-support/closure-info.nix#L16-L18 https://github.com/NixOS/nixpkgs/blob/c2e4139f043eb5d1f0f679288ec965fe1c0688cf/pkgs/build-support/closure-info.nix#L36-L38

Admittedly, this is a very surface-level comment, but I think we need to answer the following questions prior to merging:

1. Can we later rewrite `writeMultipleReferencesToFile` using the json interface for `exportReferencesGraph` while preserving the interface introduced in this PR?
2. Does `writeMultupleReferencesToFile` not duplicate e.g. `closureInfo`?
