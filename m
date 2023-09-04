From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Mon, 04 Sep 2023 07:18:18 +0000
Message-ID: <253154.c1704740293@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-1704740293
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we should get rid of format, and this way forward sounds good. Although, I'd prefer if we right away consider also https://github.com/NixOS/nixpkgs/issues/170577 as that helps flattening our dependency tree, especially now since CA-derivations are well under way.

> However, a more popular option, and the current default format in nixpkgs is `setuptools`. Luckily, we might still be able to build these packages with `format = "pyproject"` because `pyproject.toml` falls back to using `setuptools` as its build backend as [documented](https://pip.pypa.io/en/stable/reference/build-system/pyproject-toml/#fallback-behaviour) by pypa even if the package doesn't have a `pyproject.toml`. This might actually be preferred, because I ran into issues with `format = "setuptools"` when trying to [package](https://github.com/NixOS/nixpkgs/pull/253006) a `setup.py` package.

We no longer use pip during build/install.
