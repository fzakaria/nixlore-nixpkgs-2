From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpc: support darwin
Date: Mon, 29 Aug 2022 23:03:29 +0000
Message-ID: <188866.rc957861528@nixpkgs.nixlore.dev>
In-Reply-To: <188866.patch.0aaca0a6204d@nixpkgs.nixlore.dev>
References: <188866@nixpkgs.nixlore.dev> <188866.patch.0aaca0a6204d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188866#discussion_r957861528
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/binary.nix b/pkgs/development/compilers/fpc/binary.nix
> @@ -20,9 +20,26 @@ stdenv.mkDerivation rec {
>          url = "mirror://sourceforge/project/freepascal/Linux/${version}/fpc-${version}.aarch64-linux.tar";
>          sha256 = "b39470f9b6b5b82f50fc8680a5da37d2834f2129c65c24c5628a80894d565451";
>        }
> +    else if stdenv.hostPlatform.system == "aarch64-darwin" || stdenv.hostPlatform.system == "aarch64-darwin" then

```suggestion
    else 
    if stdenv.hostPlatform.system == "aarch64-darwin" || 
       stdenv.hostPlatform.system == "aarch64-darwin" then
```

Duplicated? I suppose you mean `x86_64-darwin` too? Would `stdenv.isDarwin` work same way?
