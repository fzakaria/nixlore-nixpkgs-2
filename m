From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: unbreak build
Date: Thu, 31 Dec 2020 04:47:15 +0000
Message-ID: <108020.rc550395880@nixpkgs.nixlore.dev>
In-Reply-To: <108020.patch.91d551f73ece@nixpkgs.nixlore.dev>
References: <108020@nixpkgs.nixlore.dev> <108020.patch.91d551f73ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108020#discussion_r550395880
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -1,19 +1,25 @@
> [...]
>  buildPythonPackage rec {
>    pname = "xdot";
>    version = "1.2";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "3df91e6c671869bd2a6b2a8883fa3476dbe2ba763bd2a7646cf848a9eba71b70";
> +  src = fetchFromGitHub {

I switched this because the version on pypi does not include the `test.py` script.
