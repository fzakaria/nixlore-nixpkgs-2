From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycapnp fixes
Date: Fri, 01 Jan 2021 02:56:50 +0000
Message-ID: <108088.rc550722799@nixpkgs.nixlore.dev>
In-Reply-To: <108088.rc550712199@nixpkgs.nixlore.dev>
References: <108088@nixpkgs.nixlore.dev> <108088.rc550712199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108088#discussion_r550722799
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

I just removed the test overrides – there's an upstream issue to include the test script in the pypi dist so next version bump should see tests working hopefully. Building from source is an option, but it uses "prose" which I have no experience with.
