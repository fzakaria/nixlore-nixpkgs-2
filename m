From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:52:05 +0000
Message-ID: <121648.rc625545586@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625545586
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +  propagatedBuildInputs = [ numpy pandas pillow pytest pytest-datadir pyyaml ];
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  checkInputs = [ pytestCheckHook matplotlib ];

We should run a `pythonImportsCheck` too. Usually this is covered by the test suite but it's an additional safe-guard.
