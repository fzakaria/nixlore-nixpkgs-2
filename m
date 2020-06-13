From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neuralcoref: init at 4.0
Date: Sat, 13 Jun 2020 21:45:23 +0000
Message-ID: <90252.rc439771735@nixpkgs.nixlore.dev>
In-Reply-To: <90252.patch.7775cfbf0f48@nixpkgs.nixlore.dev>
References: <90252@nixpkgs.nixlore.dev> <90252.patch.7775cfbf0f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90252#discussion_r439771735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neuralcoref/default.nix b/pkgs/development/python-modules/neuralcoref/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  doCheck = false;
> +  # checkPhase = ''
> +  #   ${python.interpreter} -m pytest spacy/tests --vectors --models --slow
> +  # '';

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
