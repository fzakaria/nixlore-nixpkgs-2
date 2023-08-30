From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.heudiconv: patch out versioningit build dependency
Date: Wed, 30 Aug 2023 11:06:02 +0000
Message-ID: <252264.rc1310097410@nixpkgs.nixlore.dev>
In-Reply-To: <252264.patch.b2e140bcbff3@nixpkgs.nixlore.dev>
References: <252264@nixpkgs.nixlore.dev> <252264.patch.b2e140bcbff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252264#discussion_r1310097410
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/heudiconv/default.nix b/pkgs/development/python-modules/heudiconv/default.nix
> @@ -23,9 +25,19 @@ buildPythonPackage rec {
> [...]
>      inherit pname version;
> -    sha256 = "sha256-UUBRC6RToj4XVbJnxG+EKdue4NVpTAW31RNm9ieF1lU=";
> +    hash = "sha256-UUBRC6RToj4XVbJnxG+EKdue4NVpTAW31RNm9ieF1lU=";
>    };
>  
> +  postPatch = ''
> +    # the package builds without versioningit
> +    sed -i '/versioningit ~=/d' pyproject.toml

nitpick but this should use substituteInPlace
