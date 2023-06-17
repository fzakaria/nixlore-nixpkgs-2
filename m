From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sat, 17 Jun 2023 00:39:45 +0000
Message-ID: <222981.rc1232902671@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.5b0229c29227@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.5b0229c29227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1232902671
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -163,6 +163,31 @@ let
> [...]
> +
> +, srcWorkDir ? null
> +
> +, sourceRoot ?
> +    if srcWorkDir == null then
> +      null
> +    else if ! builtins.isPath srcWorkDir then
> +      throw "stdenv.mkDerivation: The `srcWorkDir` attribute is expected to be a path, but it's a ${builtins.typeOf srcWorkDir} instead."

```suggestion
      throw "stdenv.mkDerivation: The `srcWorkDir` attribute must be a path, but a ${builtins.typeOf srcWorkDir} was given."
```

A bit less verbose, and more consistent with the other errors.
