From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sat, 28 Jan 2023 21:04:40 +0000
Message-ID: <212407.rc1089812171@nixpkgs.nixlore.dev>
In-Reply-To: <212407.patch.332a06e011fe@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev> <212407.patch.332a06e011fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#discussion_r1089812171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drawille/default.nix b/pkgs/development/python-modules/drawille/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "drawille";
> +  version = "0.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-t4nS8TWbEGKHibIbLfZZycPQxTiEzuJ7DYsa6Twi+8s=";
> +  };

We really want to run tests for python packages and if the pypi packages does not include the `tests.py` file we should fetch from GitHub instead.

Then use `unittestCheckHook` in `nativeCheckInputs`.

Please look at enabling tests for all python packages, should they provide any. If they don't please set up `pythonImportsCheck` instead.
