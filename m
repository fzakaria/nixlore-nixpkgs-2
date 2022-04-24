From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: fix tests, add gador as maintainer
Date: Sun, 24 Apr 2022 22:28:55 +0000
Message-ID: <169756.rc857186594@nixpkgs.nixlore.dev>
In-Reply-To: <169756.patch.6fe8ff983e26@nixpkgs.nixlore.dev>
References: <169756@nixpkgs.nixlore.dev> <169756.patch.6fe8ff983e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169756#discussion_r857186594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -25,37 +24,13 @@ buildPythonPackage rec {
> [...]
> -  preCheck = ''
> -    sed -i '/print_version_info(write)/d' tests.py
> +  # Project uses custom test setup to exclude some tests by default, so using pytest
> +  # requires more maintenance
> +  # https://github.com/rogerbinns/apsw/issues/335
> +  checkPhase = ''
> +    python setup.py test
>    '';

That should be run when no checkPhase is supplied, too.

```suggestion
  checkPhase = ''
    ${python.interpreter} setup.py test
  '';
```
