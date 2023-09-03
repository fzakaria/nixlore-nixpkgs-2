From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: deprecate format and default to pyproject
Date: Sun, 03 Sep 2023 16:21:37 +0000
Message-ID: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

Since the introduction of [PEP 518](https://peps.python.org/pep-0518/) and some following PEPs that expands on the idea, the `pyproject.toml` format has gained a lot of adoption and became the de facto format for python packages.

However, a more popular option, and the current default format in nixpkgs is `setuptools`. Luckily, we might still be able to build these packages with `format = "pyproject"` because `pyproject.toml` falls back to using `setuptools` as its build backend as [documented](https://pip.pypa.io/en/stable/reference/build-system/pyproject-toml/#fallback-behaviour) by pypa even if the package doesn't have a `pyproject.toml`. This might actually be preferred, because I ran into issues with `format = "setuptools"` when trying to [package](https://github.com/NixOS/nixpkgs/pull/253006) a `setup.py` package.

### Proposal

I am proposing to deprecate the `format` option and replacing it with a `pyproject` option for packages that don't work with pyproject. We can do this over a longer period of time:

1. [x] introduce a `pyproject` option that conflicts with the existing `format` option, where `true` is equivalent to `format = "pyproject"` and `false` is equivalent to `format = "other"` 
    - #254136 
1. [x] enforce newly added python packages to use the `pyproject` option instead of `format`
	- #254136
1. convert existing `format = "setuptools"` and `format = "pyproject"` to `pyproject = true` and the rest to `pyproject = false`
1. deprecate `format` with a warning and make the default behavior `pyproject = true` (instead of `format = "setuptools"`)
1. remove all `pyproject = true`s, as this is now the default
1. remove the `format` option altogether

### Related Issues

- #124051
- https://github.com/nix-community/nix-init/issues/119

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253154
