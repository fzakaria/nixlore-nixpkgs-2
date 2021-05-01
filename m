From: "French-isotope" <French-isotope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.fbtftp: init at 0.4
Date: Sat, 01 May 2021 21:33:02 +0000
Message-ID: <120871.rc624568759@nixpkgs.nixlore.dev>
In-Reply-To: <120871.rc623856428@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev> <120871.rc623856428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871#discussion_r624568759
X-GitHub-Login: French-isotope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbtftp/default.nix b/pkgs/development/python-modules/fbtftp/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +buildPythonPackage rec {
> +  pname = "fbtftp";
> +  version = "0.4";
> +
> +  doCheck = false;

> @French-isotope: I had a second look at the test, and actually, the network issue was because the installer tried to fetch libraries for build using pip.
> 
> You can remove the `doCheck = false` and instead provides the required dependencies:
> 
> ```
>            checkInputs = [ mock overage nose busybox ];
> ```
> 
> `busybox` is not mandatory, if not present, one test is skiped.

@guibou Nice ! How did you know where to look at to know that ?
