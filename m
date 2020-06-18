From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eliot: init at 1.12.0
Date: Thu, 18 Jun 2020 17:17:30 +0000
Message-ID: <91049.rc442382327@nixpkgs.nixlore.dev>
In-Reply-To: <91049.patch.4aa6415d112f@nixpkgs.nixlore.dev>
References: <91049@nixpkgs.nixlore.dev> <91049.patch.4aa6415d112f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91049#discussion_r442382327
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "tuFtikOSysa9BzWKrvFAxQBZqwD8ExcQEoEOM+HZS3E=";
> +  };
> +
> +  # Has a huge dependency graph for tests
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
