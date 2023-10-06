From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: Enable mapserver
Date: Fri, 06 Oct 2023 21:07:16 +0000
Message-ID: <259303.rc1349322223@nixpkgs.nixlore.dev>
In-Reply-To: <259303.patch.a5e01d9cef0f@nixpkgs.nixlore.dev>
References: <259303@nixpkgs.nixlore.dev> <259303.patch.a5e01d9cef0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259303#discussion_r1349322223
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -150,6 +150,7 @@ in mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> +    "-DWITH_SERVER=True"
>      "-DWITH_3D=True"
>      "-DWITH_PDAL=TRUE"
>      "-DENABLE_TESTS=False"

```suggestion
    (lib.cmakeBool "WITH_SERVER" true)
    (lib.cmakeBool "WITH_3D" true)
    (lib.cmakeBool "WITH_PDAL" true)
    (lib.cmakeBool "ENABLE_TESTS" false)
```
