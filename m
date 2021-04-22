From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 16:29:33 +0000
Message-ID: <120220.rc618560095@nixpkgs.nixlore.dev>
In-Reply-To: <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.patch.d44390ab1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r618560095
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,49 @@ else
> [...]
>    inherit (python) stdenv;
>  
> +  validatePythonMatches = attrName: let
> +    isPythonModule = drv:
> +      # all pythonModules have the pythonModule attribute
> +      (drv ? "pythonModule")
> +      # Some pythonModules are turned in to a pythonApplication by setting the field to false
> +      && (!builtins.isBool drv.pythonModule);

in the future we can consider a second passthru attribute so you can do this test always.
