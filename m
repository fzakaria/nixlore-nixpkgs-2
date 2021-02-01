From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 01 Feb 2021 19:19:42 +0000
Message-ID: <107268.rc568077884@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.e90ec60e33b7@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.e90ec60e33b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r568077884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -12,8 +12,14 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  preBuild = ''
> +  preConfigure = ''
>      cd ./INCHI_API/libinchi/gcc
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''

```suggestion
  '' + lib.optionalString stdenv.isDarwin ''
```
