From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 20:28:22 +0000
Message-ID: <245440.rc1275452239@nixpkgs.nixlore.dev>
In-Reply-To: <245440.patch.97f82c9d6308@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.patch.97f82c9d6308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1275452239
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
> @@ -54,7 +54,9 @@ buildPythonPackage rec {
>      pytest-mock
>      pytestCheckHook
>      setuptools
> -    tomlkit
> +    # tomlkit 0.11.6 is the last version to not rely on poetry to build,
> +    # so we use it here to prevent a circular dependency
> +    tomlkit_11_6

That's not right, there's nothing related to tomlkit newly depending on poetry in the 0.11.7 release: https://github.com/sdispater/tomlkit/compare/0.11.6...0.11.7

The error you ran into must've been this one:
```
this derivation will be built:
  /nix/store/cgyhiwnccdb2lh4q3di996iv35yk4hdf-python3.10-tomlkit-0.11.7.drv
building '/nix/store/cgyhiwnccdb2lh4q3di996iv35yk4hdf-python3.10-tomlkit-0.11.7.drv'...
[...]
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/tomlkit-0.11.7/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/tokenize.py", line 394, in open
    buffer = _builtin_open(filename, 'rb')
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
/nix/store/7aprjn0yf6p06krg4087sxvilfp4c8yy-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
For some reason there was a `setup.py` before but now there isn't anymore. I could reproduce this by just fetching the `tomlkit-0.11.6.tar.gz` from https://pypi.org/project/tomlkit/0.11.6/#files, and comparing it to the one from https://pypi.org/project/tomlkit/0.11.7/#files. The latter indeed doesn't have a `setup.py` file anymore.

I really don't know why this changed or why the `setup.py` was even generated originally, but this looks like some upstream inconsistency which shouldn't have happened.

Can you file an upstream bug for that? I think we should just downgrade to 0.11.6 until that's resolved then.
