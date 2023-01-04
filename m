From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: Generate egg-info
Date: Wed, 04 Jan 2023 18:01:53 +0000
Message-ID: <208522.rc1061752311@nixpkgs.nixlore.dev>
In-Reply-To: <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
References: <208522@nixpkgs.nixlore.dev> <208522.patch.06ca784b2593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208522#discussion_r1061752311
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
> +      $out/lib/python${pythonInterpreter.pythonVersion}/site-packages/vtk-${version}.egg-info \
> +      --subst-var-by VTK_VER "${version}"

```suggestion
    substitute ${./vtk.egg-info} \
      $out/${pythonInterpreter.sitePackages}/vtk-${version}.egg-info \
      --subst-var-by VTK_VER "${version}"
```


also pythonInterpreter should be renamed to python
