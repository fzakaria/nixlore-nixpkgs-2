From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymedio: unbreak; enable tests
Date: Thu, 11 May 2023 17:49:32 +0000
Message-ID: <231317.rc1191512248@nixpkgs.nixlore.dev>
In-Reply-To: <231317.rc1191504357@nixpkgs.nixlore.dev>
References: <231317@nixpkgs.nixlore.dev> <231317.rc1191504357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231317#discussion_r1191512248
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymedio/default.nix b/pkgs/development/python-modules/pymedio/default.nix
> @@ -18,14 +22,20 @@ buildPythonPackage rec {
> [...]
>  
> -  doCheck = false;  # requires SimpleITK python package (not in Nixpkgs)
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    cryptography
> +    nibabel
> +    pydicom
> +    simpleitk

Treewide everything in `python-modules` was changed to use `nativeCheckInputs`, so I'm keeping with that convention (also note that I know next to nothing about nixpkgs cross-compilation).
