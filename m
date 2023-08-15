From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Tue, 15 Aug 2023 10:10:30 +0000
Message-ID: <241698.c1678708496@nixpkgs.nixlore.dev>
In-Reply-To: <241698@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#issuecomment-1678708496
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poking around a little after seeing this mentioned on discourse:
- at first glance your previous change should have been equivalent to changing `propogatedBuildInputs` to `buildInputs`. Though you'd still end up with a python reference being passed https://github.com/NixOS/nixpkgs/blob/31b1973dc4eead85949acbfcbab0bf010de168a2/pkgs/development/interpreters/python/mk-python-derivation.nix#L207-L212
- changing to `buildInputs` wouldn't work for another reason as `buildPythonApplication` relies on `nix-support/propagated-build-inputs`  to build an import path https://github.com/NixOS/nixpkgs/blob/31b1973dc4eead85949acbfcbab0bf010de168a2/pkgs/development/interpreters/python/wrap.sh#L115-L122
- pre-commit is using ~`sys.executable -m precommit....` to launch meta hooks https://github.com/pre-commit/pre-commit/blob/23df082edcf80f8501d94e8a71e237d1e69ffb15/pre_commit/clientlib.py#L212

It's unclear to me just when `PYTHON_PATH` is contaminated as part of the `mkShell` call though that can be ignored for now.

I wonder if the files in https://github.com/pre-commit/pre-commit/tree/23df082edcf80f8501d94e8a71e237d1e69ffb15/pre_commit/meta_hooks can also be wrapped the way the main function is.
