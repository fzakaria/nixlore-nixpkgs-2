From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 16:16:51 +0000
Message-ID: <120220.rc618547916@nixpkgs.nixlore.dev>
In-Reply-To: <120220.rc618542925@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.rc618542925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r618547916
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,45 @@ else
> [...]
> +
> +    drvName = drv: drv.pname or drv.name;
> +    warnMismatch = drv: lib.warn ''
> +      Warning: Python version mismatch in '${name}':
> +
> +      The Python derivation '${name}' depends on a Python derivation
> +      named '${drvName drv}', but the two derivations use different versions
> +      of python:

:+1:
