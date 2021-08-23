From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.omegaconf: 1.4.1 -> 2.1.0
Date: Mon, 23 Aug 2021 18:16:47 +0000
Message-ID: <134745.rc694202380@nixpkgs.nixlore.dev>
In-Reply-To: <134745.rc692342878@nixpkgs.nixlore.dev>
References: <134745@nixpkgs.nixlore.dev> <134745.rc692342878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134745#discussion_r694202380
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
> @@ -1,20 +1,24 @@
> [...]
> -  checkInputs = [ pytest ];
> -  buildInputs = [ pytest-runner ];
> -  propagatedBuildInputs = [ pyyaml six ] ++ lib.optional isPy27 pathlib2;
> +  checkInputs = [ pytestCheckHook pytest-mock ];
> +  nativeBuildInputs = [ jre_minimal pytest-runner ];
> +  propagatedBuildInputs = [ antlr4-python3-runtime pyyaml ];
> +
> +  disabledTestPaths = [ "tests/test_pydev_resolver_plugin.py" ];  # needs pydevd - not in Nixpkgs

I've started but there are some issues with the test suite -- it takes a long time to run and some concurrency tests fail, so leaving this separate for now.
