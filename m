From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sat, 17 Jun 2023 00:43:36 +0000
Message-ID: <222981.rc1232903256@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.5b0229c29227@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.5b0229c29227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1232903256
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -163,6 +163,31 @@ let
> [...]
> +      throw "stdenv.mkDerivation: The `srcWorkDir` attribute \"${toString srcWorkDir}\" is not a directory"
> +    # All of the following conditions are always fulfilled if `src = lib.fileset.toSource { ... }`
> +    else if ! src._isLibCleanSourceWith or false then
> +      throw "stdenv.mkDerivation: If the `srcWorkDir` attribute is set, `src` must be a source-like value produced by the functions in `lib.sources`."
> +    else if ! builtins.isPath src.origSrc then
> +      throw "stdenv.mkDerivation: If the `srcWorkDir` attribute is set, `src` must be produced from a local path."
> +    else if ! lib.path.hasPrefix src.origSrc srcWorkDir then
> +      throw "stdenv.mkDerivation: The `srcWorkDir` \"${toString srcWorkDir}\" needs to be under the local path that produced the source \"${src.origSrc}\"."

```suggestion
      throw "stdenv.mkDerivation: If the `srcWorkDir` attribute is set, `src` must be produced from a local directory."
    else if ! lib.path.hasPrefix src.origSrc srcWorkDir then
      throw "stdenv.mkDerivation: The `srcWorkDir` \"${toString srcWorkDir}\" must be within the local directory that is the source of \"${src.origSrc}\"."
```

Something being "under a path" doesn't really make sense to me.
