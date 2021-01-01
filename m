From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycapnp fixes
Date: Fri, 01 Jan 2021 01:17:49 +0000
Message-ID: <108088.rc550715474@nixpkgs.nixlore.dev>
In-Reply-To: <108088.rc550712199@nixpkgs.nixlore.dev>
References: <108088@nixpkgs.nixlore.dev> <108088.rc550712199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108088#discussion_r550715474
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkgconfig/default.nix b/pkgs/development/python-modules/pkgconfig/default.nix
> @@ -19,11 +19,9 @@ buildPythonPackage rec {
>  
>    checkInputs = [ nose ];
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  propagatedNativeBuildInputs = [ pkgconfig ];
>  
> -  checkPhase = ''
> -    nosetests

Turns out the pypi distribution strips the test files. Also the project moved to pytest. I'll fix/rebase, then @ you when done.
