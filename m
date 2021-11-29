From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Mon, 29 Nov 2021 04:00:36 +0000
Message-ID: <146430.rc758024612@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc756474338@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc756474338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r758024612
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-runner

It increases the closure size and breaks cross compiling. When cross compiling, tests are not run and `checkInputs` are not available. However, since `pytest-runner` is listed in `setup_requires=setup_requirements` (inside setup.py) it would cause the entire package to fail to build.
