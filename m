From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymedio: unbreak; enable tests
Date: Thu, 11 May 2023 18:31:28 +0000
Message-ID: <231317.rc1191550878@nixpkgs.nixlore.dev>
In-Reply-To: <231317.rc1191504357@nixpkgs.nixlore.dev>
References: <231317@nixpkgs.nixlore.dev> <231317.rc1191504357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231317#discussion_r1191550878
X-GitHub-Login: lucasew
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

So that change need to happen again because there are about 30 occurences of ' checkInputs' there
