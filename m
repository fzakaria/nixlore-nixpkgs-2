From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.duecredit: init at 0.8.0
Date: Fri, 12 Jun 2020 16:55:43 +0000
Message-ID: <89971.rc439535776@nixpkgs.nixlore.dev>
In-Reply-To: <89971.patch.cab752a97afb@nixpkgs.nixlore.dev>
References: <89971@nixpkgs.nixlore.dev> <89971.patch.cab752a97afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89971#discussion_r439535776
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ rnc2rng ];
> +
> +  propagatedBuildInputs = [ lxml ];
> +
> +  checkInputs = [ nose git ];
> +  checkPhase = "nosetests tests";
> +  doCheck = false;  # seems to want a Git repository, but fetchgit with leaveDotGit also fails

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
