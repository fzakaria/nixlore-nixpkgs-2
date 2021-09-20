From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Add `variantSuffix`, fix `musl`+`integer-simple`
Date: Mon, 20 Sep 2021 16:07:17 +0000
Message-ID: <138524.rc712311811@nixpkgs.nixlore.dev>
In-Reply-To: <138524.patch.b2665032f10e@nixpkgs.nixlore.dev>
References: <138524@nixpkgs.nixlore.dev> <138524.patch.b2665032f10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138524#discussion_r712311811
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -139,7 +145,7 @@ in
>  stdenv.mkDerivation rec {
>    inherit version;
>  
> -  name = "ghc-${version}-binary";
> +  name = "ghc-${version}-binary${binDistUsed.variantSuffix}";

Appending something to a derivation `name` is usually a bad idea since `builtins.parseDrvName` interprets everything after the first number after a dash as the version.

We are already doing this for the binary ones, but we shouldn't expand this. So let's take this opportunity to redo the naming of the binary derivations as well and move the `-binary` suffix before the version number (maybe in a separate commit?):

```suggestion
  name = "ghc-binary${binDistUsed.variantSuffix}-${version}";
```

Of course would need to be reflected in the other derivations as well. If you don't feel like doing it, I can also take care of that for you.
