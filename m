From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopencl: enable package build for macOS
Date: Thu, 15 Oct 2020 05:14:24 +0000
Message-ID: <99921.rc505168419@nixpkgs.nixlore.dev>
In-Reply-To: <99921.patch.26da0ea95ded@nixpkgs.nixlore.dev>
References: <99921@nixpkgs.nixlore.dev> <99921.patch.26da0ea95ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99921#discussion_r505168419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -12,14 +12,18 @@
> [...]
> +, libGL_driver
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  os-specific-buildInputs =
> +    if stdenv.isDarwin then [ libGL_driver.dev ] else [ ocl-icd ];
> +in buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
