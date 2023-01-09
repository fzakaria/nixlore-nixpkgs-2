From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: Generate egg-info
Date: Mon, 09 Jan 2023 13:35:36 +0000
Message-ID: <208522.rc1064646636@nixpkgs.nixlore.dev>
In-Reply-To: <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
References: <208522@nixpkgs.nixlore.dev> <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208522#discussion_r1064646636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -89,6 +89,13 @@ in stdenv.mkDerivation rec {
>      sed -i 's/fprintf(output, shift)/fprintf(output, "%s", shift)/g' ./ThirdParty/libxml2/vtklibxml2/xpath.c
>    '';
>  
> +  postInstall = optionalString enablePython ''
> +    substitute \
> +      ${./vtk.egg-info} \
> +      $out/lib/python${python.pythonVersion}/site-packages/vtk-${version}.egg-info \

This should use python.sitePackages
