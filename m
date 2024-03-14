From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Thu, 14 Mar 2024 20:03:24 +0000
Message-ID: <178717.rc1525426900@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1518978226@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1518978226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1525426900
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

I'm not sure why would `referencesByPopularity` set `exportReferences.graph` to a `Path` instead of a `List Path`, which the other derivation did. If that accepts lists, there's no reason to do the "write a file with all the root paths, then filter that file out from the closure" trick they do in `dockerTools`' `default.nix`
