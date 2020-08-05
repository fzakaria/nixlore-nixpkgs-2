From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parsedmarc: init at 6.10.0
Date: Wed, 05 Aug 2020 04:12:06 +0000
Message-ID: <92836.rc465460839@nixpkgs.nixlore.dev>
In-Reply-To: <92836.patch.a6b19e91930a@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev> <92836.patch.a6b19e91930a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836#discussion_r465460839
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expiringdict/default.nix b/pkgs/development/python-modules/expiringdict/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  disabled = !python.isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0l421pczpglfwqhl1kcb7wrfxg4554p6v7yjlg4c698448ks8azy";
> +  };
> +
> +  doCheck = false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
