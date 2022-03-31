From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: make closer to upstream
Date: Thu, 31 Mar 2022 12:04:08 +0000
Message-ID: <157629.rc839526932@nixpkgs.nixlore.dev>
In-Reply-To: <157629.patch.9aa4c5dbfc80@nixpkgs.nixlore.dev>
References: <157629@nixpkgs.nixlore.dev> <157629.patch.9aa4c5dbfc80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157629#discussion_r839526932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32765,8 +32765,16 @@ with pkgs;
>    ifstat-legacy = callPackage ../tools/networking/ifstat-legacy { };
>  
>    isabelle = callPackage ../applications/science/logic/isabelle {
> -    polyml = lib.overrideDerivation polyml (_: {
> +    polyml = polyml.overrideAttrs (_: {
>        configureFlags = [ "--enable-intinf-as-int" "--with-gmp" "--disable-shared" ];
> +      buildFlags = [ "compiler" ];
> +      version = "for-isabelle-2021-1";

```suggestion
      pname = "polyml-for-isabelle";
      version = "2021-1";
      configureFlags = [ "--enable-intinf-as-int" "--with-gmp" "--disable-shared" ];
      buildFlags = [ "compiler" ];
```
