From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupytext: fix tests
Date: Tue, 11 May 2021 16:07:21 +0000
Message-ID: <122469.rc630323631@nixpkgs.nixlore.dev>
In-Reply-To: <122469.patch.c9775b99ea7c@nixpkgs.nixlore.dev>
References: <122469@nixpkgs.nixlore.dev> <122469.patch.c9775b99ea7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122469#discussion_r630323631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
> @@ -39,13 +39,15 @@ buildPythonPackage rec {
> [...]
> +    pytest
>    ];
> -  # pre-commit tests require a Git repository.
> -  pytestFlagsArray = [ "--ignore-glob='tests/test_pre_commit_*.py'" ];
> +  checkPhase = ''
> +    # Pre-commit tests expect the source directory to be a Git repository.
> +    HOME=$TMPDIR pytest --ignore-glob='tests/test_pre_commit_*.py'
> +  '';

Please switch back to pytestCheckHook and export HOME in preCheck and add ignore-glob to pytestCheckArray.
