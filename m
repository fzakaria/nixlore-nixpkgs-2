From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Thu, 03 Aug 2023 01:19:16 +0000
Message-ID: <245670.rc1282545521@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1282027828@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1282027828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1282545521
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

>  But nativeCheckInputs is not defined anywhere.

You're absolutely right, my mistake. The PyPI package does not include tests, does that mean I should fetch from GitHub instead?
