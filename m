From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update Haskell package set to Stackage Nightly 2021-02-02 (plus other fixes)
Date: Tue, 02 Feb 2021 20:11:09 +0000
Message-ID: <111678.rc568897697@nixpkgs.nixlore.dev>
In-Reply-To: <111678.patch.b1d2e3b10ff5@nixpkgs.nixlore.dev>
References: <111678@nixpkgs.nixlore.dev> <111678.patch.b1d2e3b10ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111678#discussion_r568897697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.3.nix b/pkgs/development/compilers/ghc/8.10.3.nix
> @@ -107,7 +107,15 @@ stdenv.mkDerivation (rec {
> [...]
> +    # See upstream patch at
> +    # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/4885. Since we build
> +    # from source distributions, the auto-generated configure script needs to be
> +    # patched as well, therefore we use an in-tree patch instead of pulling the
> +    # upstream patch. Don't forget to check backport status of the upstream patch
> +    # when adding new GHC releases in nixpkgs.
> +    ./respect-ar-path.patch
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
