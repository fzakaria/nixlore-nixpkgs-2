From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Tue, 30 Nov 2021 17:51:10 +0000
Message-ID: <147036.rc759524404@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc757457309@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc757457309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r759524404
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

Thank you! I'm trying this now:
```
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace '"--flake8",' "" \
      --replace '"--tb=short",' "" \
      --replace '"--cov=result",' "" \
      --replace '"--cov=tests",' "" \
      --replace '"--cov-report=term",' "" \
      --replace '"--cov-report=xml",' ""
  '';
```
It works, but it's quite verbose.

There is a problem here though. Github has `tests` folder, and its 0.7 release has tests, but Pypi package doesn't.
Would you want to switch the dependency to a gtihub tag?
