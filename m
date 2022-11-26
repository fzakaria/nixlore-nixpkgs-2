From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python `optional-dependencies` build-time support
Date: Sat, 26 Nov 2022 00:28:03 +0000
Message-ID: <202948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202948
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some python applications use [optional dependencies](https://setuptools.pypa.io/en/latest/userguide/dependency_management.html#optional-dependencies) / `extras_requires` to represent support for non-essential features.

Being able to set `extraDependencies = [ "feat1" "feat2" ]` or something in a derivation would be nice, similar to how `buildFeatures = []` works in `buildRustPackage`.

### Technical details

The setuptools build hook [calls `pip install -e .` directly](https://github.com/NixOS/nixpkgs/blob/d1fd77a82f653bbafb17a207e3073f38379e60af/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh#L35) and does not allow any environment variables to customize the invocation. Installing optional dependencies seems to require running `pip install -e '.[feat1,feat2,etc]'` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202948
