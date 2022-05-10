From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vyper: relax semantic-version dependency
Date: Tue, 10 May 2022 20:18:03 +0000
Message-ID: <172350.rc869645889@nixpkgs.nixlore.dev>
In-Reply-To: <172350.patch.eee661ba01f0@nixpkgs.nixlore.dev>
References: <172350@nixpkgs.nixlore.dev> <172350.patch.eee661ba01f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172350#discussion_r869645889
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -10,8 +10,18 @@ let
> [...]
> +  semantic-version-285 = semantic-version.overridePythonAttrs (old: rec {
> +    pname = "semantic_version";
> +    version = "2.8.5";
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "d2cb2de0558762934679b9a104e82eca7af448c9f4974d1f3eeccff651df8a54";
> +    };
> +  });

Ok, this confused me a lot because this is outside the `python-modules` but it is a Python package.

```
$ rg vyper
pkgs/top-level/python-packages.nix
10838:  vyper = callPackage ../development/compilers/vyper { };

pkgs/top-level/all-packages.nix
14001:  vyper = with python3Packages; toPythonApplication vyper;
...
````

We can't really do this kinda of override. The issue is because if we try to put at the same `buildInputs` both this package and another package that depends on `semantic-version`, weird things will happen. If this was outside the `python-modules` (as a Python application instead) it would be fine because you can't really add it to `PYTHONPATH`, but the way it is currently is is dangerous.
