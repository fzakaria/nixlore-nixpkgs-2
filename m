From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: Generate egg-info
Date: Thu, 05 Jan 2023 09:12:09 +0000
Message-ID: <208522.rc1062254505@nixpkgs.nixlore.dev>
In-Reply-To: <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
References: <208522@nixpkgs.nixlore.dev> <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208522#discussion_r1062254505
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -89,6 +89,12 @@ in stdenv.mkDerivation rec {
>      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
>    '';
>  
> +  postInstall = optionalString enablePython ''
> +    substitute ${./vtk.egg-info} \
> +      $out/${python.sitePackages}/vtk-${version}.egg-info \

`pythonInterpreter` should be replaced by `python` in the whole file. Also in `python-packages.nix` please replace `pythonInterpreter = python;` with `inherit (self) python;`.
