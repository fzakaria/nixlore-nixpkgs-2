From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Markups: disable some failing tests
Date: Fri, 07 May 2021 17:36:47 +0000
Message-ID: <122038.rc628394758@nixpkgs.nixlore.dev>
In-Reply-To: <122038.patch.78e778320d55@nixpkgs.nixlore.dev>
References: <122038@nixpkgs.nixlore.dev> <122038.patch.78e778320d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122038#discussion_r628394758
X-GitHub-Login: mweinelt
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

Yes, but why do they fail? Did you investigate the reason?
