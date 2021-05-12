From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: fix darwin build
Date: Wed, 12 May 2021 17:45:42 +0000
Message-ID: <122621.rc631268646@nixpkgs.nixlore.dev>
In-Reply-To: <122621.rc631178005@nixpkgs.nixlore.dev>
References: <122621@nixpkgs.nixlore.dev> <122621.rc631178005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122621#discussion_r631268646
X-GitHub-Login: stephank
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

I understand less variables is preferred, but this suggestion still refers to `libName`, and would result in messy long lines if inlined. (Removing `cxx` is doable, though.)
