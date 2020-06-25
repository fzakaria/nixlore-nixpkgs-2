From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:35:59 +0000
Message-ID: <91523.rc445875826@nixpkgs.nixlore.dev>
In-Reply-To: <91523@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445875826
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/MeshLabXML/default.nix b/pkgs/development/python-modules/MeshLabXML/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "2018.3";
> +  name = "${pname}-${version}";
> +
> +  disabled = (pythonOlder "2.7");
> +
> +  propagatedBuildInputs = [ ];
> +
> +  doCheck = false; # This library does not have any tests at this point.

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
