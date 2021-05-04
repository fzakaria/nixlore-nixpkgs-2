From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:27:43 +0000
Message-ID: <121648.rc625534968@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.e6d1079b9b99@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.e6d1079b9b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625534968
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
> @@ -1,39 +1,47 @@
> [...]
> -  # requires test notebooks which are not shipped with the pypi release
> -  # also, pypi no longer includes tests
> -  doCheck = false;
> -  checkPhase = ''
> -    pytest
> -  '';
> +  # pre-commit tests require a Git repository.
> +  pytestFlagsArray = [ "--ignore-glob='tests/test_pre_commit_*.py'" ];

You could give `disabledTestPaths` a try to exclude tests.
