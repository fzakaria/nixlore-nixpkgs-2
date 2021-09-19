From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy-stl: use pytestCheckHook
Date: Sun, 19 Sep 2021 21:30:28 +0000
Message-ID: <136775.rc711805855@nixpkgs.nixlore.dev>
In-Reply-To: <136775.patch.019200160c25@nixpkgs.nixlore.dev>
References: <136775@nixpkgs.nixlore.dev> <136775.patch.019200160c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136775#discussion_r711805855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-stl/default.nix b/pkgs/development/python-modules/numpy-stl/default.nix
> @@ -9,15 +18,24 @@ buildPythonPackage rec {
>      sha256 = "3e635b6fb6112a3c5e00e9e20eedab93b9b0c45ff1cc34eb7bdc0b3e922e2d77";
>    };
>  
> -  checkInputs = [ pytest pytest-runner ];
> +  propagatedBuildInputs = [
> +    cython
> +    enum34

That shouldn't be required on 3.8 and 3.9.
