From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Markups: disable some failing tests
Date: Fri, 07 May 2021 18:52:08 +0000
Message-ID: <122038.rc628435927@nixpkgs.nixlore.dev>
In-Reply-To: <122038.rc628394758@nixpkgs.nixlore.dev>
References: <122038@nixpkgs.nixlore.dev> <122038.rc628394758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122038#discussion_r628435927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Markups/default.nix b/pkgs/development/python-modules/Markups/default.nix
> @@ -16,9 +17,16 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  checkInputs = [ markdown docutils pygments ];
>    propagatedBuildInputs = [ python-markdown-math ];
>  
> +  checkInputs = [ pytestCheckHook markdown docutils pygments ];
> +  disabledTests = [
> +    # these tests fail on the current version

No, not really.
