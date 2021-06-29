From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlalchemy: 1.4.19 -> 1.4.20
Date: Tue, 29 Jun 2021 13:55:46 +0000
Message-ID: <128630.rc660642498@nixpkgs.nixlore.dev>
In-Reply-To: <128630.patch.451db11af070@nixpkgs.nixlore.dev>
References: <128630@nixpkgs.nixlore.dev> <128630.patch.451db11af070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128630#discussion_r660642498
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
> @@ -16,11 +17,18 @@ buildPythonPackage rec {
> [...]
> +    runHook preCheck
> +    ${python.interpreter} -m unittest discover -v greenlet.tests
> +    runHook postCheck
> +  '';
>  
> -  meta = {
> +  meta = with lib; {
>      homepage = "https://pypi.python.org/pypi/greenlet";

https://greenlet.readthedocs.io/ or https://github.com/python-greenlet/greenlet
