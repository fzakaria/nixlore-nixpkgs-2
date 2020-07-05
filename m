From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Sun, 05 Jul 2020 23:26:34 +0000
Message-ID: <92385.rc449930324@nixpkgs.nixlore.dev>
In-Reply-To: <92385.patch.37a5f2452b62@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev> <92385.patch.37a5f2452b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#discussion_r449930324
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "schollii";
> +    repo = "pypubsub";
> +    rev = "v4.0.3";
> +    sha256 = "02j74w28wzmdvxkk8i561ywjgizjifq3hgcl080yj0rvkd3wivlb";
> +  };
> +
> +  doCheck = false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
