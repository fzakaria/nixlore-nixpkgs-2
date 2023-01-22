From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.vector: adjust inputs
Date: Sun, 22 Jan 2023 18:37:56 +0000
Message-ID: <211929.rc1083520992@nixpkgs.nixlore.dev>
In-Reply-To: <211929.rc1083339282@nixpkgs.nixlore.dev>
References: <211929@nixpkgs.nixlore.dev> <211929.rc1083339282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211929#discussion_r1083520992
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
> @@ -21,17 +27,31 @@ buildPythonPackage rec {
> [...]
> -  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [
> +    "vector"
> +  ];
>  
> -  pythonImportsCheck = [ "vector" ];
> +  disabledTestPaths = [
> +    # jupyter_client.kernelspec.NoSuchKernel: No such kernel named python3

Thanks, added.
