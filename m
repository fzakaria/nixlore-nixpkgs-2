From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 29 Nov 2021 21:05:47 +0000
Message-ID: <147036.rc758734987@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc757457309@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc757457309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r758734987
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-result/default.nix b/pkgs/development/python-modules/python-result/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-vWSUNfv0V94y5elB1j14fCEZOxJtSMhIRY3doWg96YA=";
> +  };
> +
> +  pythonImportsCheck = [ "result" ];
> +

Having a hard time making it run.
Adding this
```
  checkInputs = [
    pytestCheckHook
  ];
```
gives me 
```
Executing pytestCheckPhase
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --flake8 --cov=result --cov=tests --cov-report=term --cov-report=xml
  inifile: /build/result-0.7.0/pyproject.toml
  rootdir: /build/result-0.7.0
```
