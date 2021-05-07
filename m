From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Markups: disable some failing tests
Date: Fri, 07 May 2021 17:39:09 +0000
Message-ID: <122038.rc628395987@nixpkgs.nixlore.dev>
In-Reply-To: <122038.rc628394758@nixpkgs.nixlore.dev>
References: <122038@nixpkgs.nixlore.dev> <122038.rc628394758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122038#discussion_r628395987
X-GitHub-Login: eduardosm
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

https://github.com/NixOS/nixpkgs/pull/121017#issuecomment-834485828
