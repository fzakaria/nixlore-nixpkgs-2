From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: fix darwin build
Date: Wed, 12 May 2021 16:01:50 +0000
Message-ID: <122621.rc631181925@nixpkgs.nixlore.dev>
In-Reply-To: <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
References: <122621@nixpkgs.nixlore.dev> <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122621#discussion_r631181925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix b/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix
> @@ -18,13 +23,16 @@ stdenv.mkDerivation rec {
> [...]
> +    ${cxx} -shared -o ${libName} \
> +        ${if stdenv.cc.isClang then "" else "-Wl,-soname,${libName}"} \
>          ipasirglucoseglue.o libipasirglucose4.a
>    '';
>  
>    installPhase = ''
> -    install -D libipasirglucose4.so $out/lib/libipasirglucose4.so
> +    install -D ${libName} $out/lib/${libName}

```suggestion
    install -D libipasirglucose4.* -t $out/lib/
```
