From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.psutil: disable impure cpu_freq test
Date: Thu, 25 Feb 2021 08:08:18 +0000
Message-ID: <114249.rc582621157@nixpkgs.nixlore.dev>
In-Reply-To: <114249.patch.4f702f7e3063@nixpkgs.nixlore.dev>
References: <114249@nixpkgs.nixlore.dev> <114249.patch.4f702f7e3063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114249#discussion_r582621157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
> @@ -18,15 +18,20 @@ buildPythonPackage rec {
> [...]
>    # tests segfaults on darwin https://github.com/giampaolo/psutil/issues/1715
>    doCheck = !stdenv.isDarwin && stdenv.isx86_64;
> -  checkInputs = [ pytest ]
> +  checkInputs = [ pytestCheckHook ]
>      ++ lib.optionals isPy27 [ mock ipaddress unittest2 ];
> -  # out must be referenced as test import paths are relative
> +  pytestFlagsArray = [
> +    "$out/${python.sitePackages}/psutil/tests/test_system.py"

Why are we not using the relative path in source?
