From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycocotools: init at 2.0.0
Date: Fri, 12 Jun 2020 17:24:50 +0000
Message-ID: <90127.rc439549797@nixpkgs.nixlore.dev>
In-Reply-To: <90127.patch.7c71d09c1532@nixpkgs.nixlore.dev>
References: <90127@nixpkgs.nixlore.dev> <90127.patch.7c71d09c1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90127#discussion_r439549797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycocotools/default.nix b/pkgs/development/python-modules/pycocotools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version ;
> +    sha256 = "cbb8c2fbab80450a67ee9879c63b0bc8a69e58dd9a0153d55de404c0d383a94b";
> +  };
> +
> +  nativeBuildInputs = [
> +    cython
> +    numpy

numpy will likely be needed at runtime
```suggestion
  ];

  propagatedBuildInputs = [  numpy
```
