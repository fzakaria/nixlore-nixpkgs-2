From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 16:31:47 +0000
Message-ID: <120220.rc618562158@nixpkgs.nixlore.dev>
In-Reply-To: <120220.rc618560095@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.rc618560095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r618562158
X-GitHub-Login: grahamc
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

I was just going to call out this condition and check to see if you thought it was the right condition!
