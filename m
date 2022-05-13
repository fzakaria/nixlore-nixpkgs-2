From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: pipInstallFlags for shell hooks
Date: Fri, 13 May 2022 22:42:05 +0000
Message-ID: <172936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172936
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`buildPythonPackage` can be called with a `pipInstallFlags` argument to add flags to the `pip install` invocation used to install a package. However, the shell hook for [setuptools](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh) (and other shell hooks) hardcode the `pip` invocation with no ability to pass additional arguments.

The simplest strategy would just be to utilize the same `pipInstallFlags` in those hooks as well, but maybe there's other ideas here too, like the `setupPyGlobalFlags` or similar.

## My use-case

Pip's current behavior is to try and install VCS-specified dependencies, even if they are already installed. Hence when Nix installs the package, pip tries to reach out to pull the code from the VCS URL, which of course doesn't work well with Nix. See https://github.com/pypa/pip/issues/10614 and the related linked issues.

I currently get around this by adding `--use-deprecated legacy-resolver` to my packages within my Python overlay set to get around this behavior. However, since the `pipInstallFlags` are not propagated to the shell hook's `pip install` calls, I can't get a shell/development environment without writing a custom `shellHook`.

My shell hook that does work for me is basically the same as the setuptools build hook but with one flag added:

```
shellHook = ''
if test -e setup.py; then
    tmp_path=$(mktemp -d)
    export PATH="$tmp_path/bin:$PATH"
    export PYTHONPATH="$tmp_path/lib/python${python.pythonVersion}/site-packages:$PYTHONPATH"
    mkdir -p "$tmp_path/lib/python${python.pythonVersion}/site-packages"
    eval "python -m pip install -e . --prefix $tmp_path --no-build-isolation --use-deprecated legacy-resolver >&2"
    export NIX_PYTHONPATH="$tmp_path/lib/python${python.pythonVersion}/site-packages:$NIX_PYTHONPATH"
fi
'';
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `.../nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172936
