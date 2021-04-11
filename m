From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proj: 6.3.1 -> 7.2.1 and related updates
Date: Sun, 11 Apr 2021 20:46:09 +0000
Message-ID: <119168.rc611243872@nixpkgs.nixlore.dev>
In-Reply-To: <119168.patch.140e41442f68@nixpkgs.nixlore.dev>
References: <119168@nixpkgs.nixlore.dev> <119168.patch.140e41442f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119168#discussion_r611243872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
> @@ -28,33 +36,59 @@ buildPythonPackage rec {
> [...]
> +    # We need to build extensions locally to run tests
> +    ${python.interpreter} setup.py build_ext --inplace
> +    cd test
> +  '';
>  
> -  # prevent importing local directory
> -  preCheck = "cd test";
>    pytestFlagsArray = [

Please use disabledTestPaths.
