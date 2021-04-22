From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 17:32:26 +0000
Message-ID: <120220.rc618607022@nixpkgs.nixlore.dev>
In-Reply-To: <120220.rc618577043@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev> <120220.rc618577043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#discussion_r618607022
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -104,6 +104,49 @@ else
> [...]
> +      The Python derivation '${name}' depends on a Python derivation
> +      named '${drvName drv}', but the two derivations use different versions
> +      of Python:
> +
> +          ${leftPadName name (drvName drv)} uses ${python}
> +          ${leftPadName (drvName drv) name} uses ${toString drv.pythonModule}
> +
> +      Possible solutions:

What do you think about this?

```
trace: warning: Python version mismatch in 'hi-bogus':

The Python derivation 'hi-bogus' depends on a Python derivation
named 'flake8', but the two derivations use different versions
of Python:

    'hi-bogus' uses /nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8
      'flake8' uses /nix/store/pp0fp5zds7wqhyx6zqnnxl2aqzf4a51r-python-2.7.18

Possible solutions:

  * If 'flake8' is a Python library, change the reference to 'flake8'
    in the propagatedBuildInputs of 'hi-bogus' to use a 'flake8' built from the same
    version of Python

  * If 'flake8' provides executables, move the reference to 'flake8' in
    'hi-bogus' from propagatedBuildInputs to nativeBuildInputs

 at /home/grahamc/projects/github.com/NixOS/nixpkgs/test.nix:5:3

```
