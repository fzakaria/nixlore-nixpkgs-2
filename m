From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: fix and document pack install
Date: Mon, 08 Mar 2021 08:40:54 +0000
Message-ID: <115381.rc589251092@nixpkgs.nixlore.dev>
In-Reply-To: <115381.patch.09eca0013a5c@nixpkgs.nixlore.dev>
References: <115381@nixpkgs.nixlore.dev> <115381.patch.09eca0013a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115381#discussion_r589251092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -39,6 +69,8 @@ stdenv.mkDerivation {
>  
>    cmakeFlags = [ "-DSWIPL_INSTALL_IN_LIB=ON" ];
>  
> +  preInstall = "mkdir -p $out/lib/swipl/pack";

```suggestion
  preInstall = ''
  	mkdir -p $out/lib/swipl/pack
  '';
```
