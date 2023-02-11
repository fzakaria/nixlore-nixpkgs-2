From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dynaconf: init at 3.1.11
Date: Sat, 11 Feb 2023 23:34:26 +0000
Message-ID: <214863.rc1103710830@nixpkgs.nixlore.dev>
In-Reply-To: <214863.patch.82e09adcaa98@nixpkgs.nixlore.dev>
References: <214863@nixpkgs.nixlore.dev> <214863.patch.82e09adcaa98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214863#discussion_r1103710830
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-2c+1D9SnGlQ/0jhF1PWFtiC2/22dPMGCXGFPeyCXyzk=";
> +  };
> +
> +  propagatedBuildInputs =
> +    [setuptools]

I think this is needed since without it this stacktrace appeared when attempting to import this package.
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/w27jgd5gnsvf03kfk67y19sc9vrk4npa-python3.11-dynaconf-3.1.11/lib/python3.11/site-packages/dynaconf/__init__.py", line 5, in <module>
    from dynaconf.contrib import DjangoDynaconf  # noqa
  File "/nix/store/w27jgd5gnsvf03kfk67y19sc9vrk4npa-python3.11-dynaconf-3.1.11/lib/python3.11/site-packages/dynaconf/contrib/__init__.py", line 4, in <module>
    from dynaconf.contrib.flask_dynaconf import DynaconfConfig  # noqa
  File "/nix/store/w27jgd5gnsvf03kfk67y19sc9vrk4npa-python3.11-dynaconf-3.1.11/lib/python3.11/site-packages/dynaconf/contrib/flask_dynaconf.py", line 17, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
I'm unsure why `pythonImportsCheck` didn't catch this, but I did see it in a nix-shell I instantiated with this commit.
