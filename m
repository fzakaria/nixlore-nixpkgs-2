From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Fri, 27 Nov 2020 19:09:28 +0000
Message-ID: <105078.rc531736377@nixpkgs.nixlore.dev>
In-Reply-To: <105078.patch.6c86b393aec3@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev> <105078.patch.6c86b393aec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#discussion_r531736377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-air-control/default.nix b/pkgs/development/python-modules/py-air-control/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0g9qkaygjyyxkhgx51m8hhj9inlzmynzw6l4vp7g1cflrn8g3i92";
> +  };
> +
> +  propagatedBuildInputs = [ pycryptodomex coapthon3 ];
> +
> +  # Disabling tests because they are not included in the package.
> +  doCheck = false;

Please see if the github repo has tests

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
