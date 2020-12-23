From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Wed, 23 Dec 2020 17:54:04 +0000
Message-ID: <107268.rc548090848@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.e90ec60e33b7@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.e90ec60e33b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r548090848
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -12,9 +12,14 @@ stdenv.mkDerivation {
> [...]
>      cd ./INCHI_API/libinchi/gcc
> -  '';
> +  '' + (if stdenv.isDarwin then ''
> +    substituteInPlace makefile --replace ",--version-script=libinchi.map" ""
> +    substituteInPlace makefile --replace "LINUX_Z_RELRO = ,-z,relro" ""
> +    substituteInPlace makefile --replace "-soname" "-install_name"
> +    substituteInPlace makefile --replace "gcc" $CC
> +  '' else "");

```suggestion
  '' + stdenv.lib.optionalString stdenv.isDarwin ''
    substituteInPlace makefile --replace ",--version-script=libinchi.map" ""
    substituteInPlace makefile --replace "LINUX_Z_RELRO = ,-z,relro" ""
    substituteInPlace makefile --replace "-soname" "-install_name"
    substituteInPlace makefile --replace "gcc" $CC
  '';
```
