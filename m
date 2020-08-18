From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Tue, 18 Aug 2020 17:11:21 +0000
Message-ID: <94537.rc472353135@nixpkgs.nixlore.dev>
In-Reply-To: <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r472353135
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspread/default.nix b/pkgs/development/python-modules/pyspread/default.nix
> @@ -25,32 +18,46 @@ buildPythonPackage rec {
>      sha256 = "117268cbeb225e0aca4c59381b7bdf5333bf95ca85c1db410a326a887a74f3da";
>    };
>  
> -  propagatedBuildInputs = [ numpy wxPython matplotlib pycairo python-gnupg xlrd xlwt jedi pyenchant basemap pygtk ];
> -  # Could also (optionally) add pyrsvg and python bindings for libvlc
> +  requiredPythonDependencies = [

`buildPythonPackage` does not have these parameters, so move them into a let..in expression
