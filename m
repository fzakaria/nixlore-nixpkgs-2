From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: fix darwin build
Date: Wed, 12 May 2021 15:58:58 +0000
Message-ID: <122621.rc631178005@nixpkgs.nixlore.dev>
In-Reply-To: <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
References: <122621@nixpkgs.nixlore.dev> <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122621#discussion_r631178005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix b/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix
> @@ -18,13 +23,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  makeFlags = [ "CXX=${cxx}" ];
> +
>    postBuild = ''
> -    g++ -shared -Wl,-soname,libipasirglucose4.so -o libipasirglucose4.so \
> +    ${cxx} -shared -o ${libName} \
> +        ${if stdenv.cc.isClang then "" else "-Wl,-soname,${libName}"} \
>          ipasirglucoseglue.o libipasirglucose4.a

```suggestion
    ${stdenv.cc.targetPrefix}c++ -shared -o ${libName} \
        ${lib.optionalString (!stdenv.cc.isClang) "-Wl,-soname,${libName}"} \
        ipasirglucoseglue.o libipasirglucose4.a
```
