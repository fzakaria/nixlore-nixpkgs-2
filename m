From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad(-unstable): bump to latest version, cleanup and fixes
Date: Thu, 30 Mar 2023 13:41:25 +0000
Message-ID: <221099.rc1153283779@nixpkgs.nixlore.dev>
In-Reply-To: <221099.patch.23849267ee0f@nixpkgs.nixlore.dev>
References: <221099@nixpkgs.nixlore.dev> <221099.patch.23849267ee0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221099#discussion_r1153283779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -97,48 +81,49 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://gitlab.com/kicad/code/kicad/-/issues/12491
> +    # should be resolved in the next release
> +    "-DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_eeschema'"
>    ]
> -  ++ optionals (withScripting) [
> -    "-DKICAD_SCRIPTING_WXPYTHON=ON"
> +  ++ optionals (!stable) [ # workaround for https://gitlab.com/kicad/code/kicad/-/issues/14346
> +    "-DPYTHON_SITE_PACKAGE_PATH=${placeholder "out"}/lib/python${lib.versions.majorMinor python.version}/site-packages"

```suggestion
    "-DPYTHON_SITE_PACKAGE_PATH=${placeholder "out"}/${python.sitePackages}/"
```
