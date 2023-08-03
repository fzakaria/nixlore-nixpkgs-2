From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Thu, 03 Aug 2023 01:26:23 +0000
Message-ID: <245670.rc1282548414@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1282512481@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1282512481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1282548414
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbqa/default.nix b/pkgs/development/python-modules/nbqa/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    jupytext = [ jupytext ];
> +    mypy = [ mypy ];
> +    pylint = [ pylint ];
> +    pyupgrade = [ pyupgrade ];
> +    ruff = [ ruff ];
> +  };
> +
> +  propagatedBuildInputs = [ autopep8 ipython tokenize-rt tomli ] ++ passthru.optional-dependencies.all;

Without the optional dependencies the package is a bit useless, because it's a wrapper for those other packages. How is this normally solved in a user-friendly way? We'd have to somehow communicate to the user that they need to install additional packages to do anything useful. Or are the optional dependencies somehow signalled to the end user?
