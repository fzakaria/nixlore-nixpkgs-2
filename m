From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add some Python 3.x packages
Date: Sun, 23 Oct 2022 13:00:18 +0000
Message-ID: <197288.rc1002706902@nixpkgs.nixlore.dev>
In-Reply-To: <197288.patch.c53f3cebb4bc@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev> <197288.patch.c53f3cebb4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288#discussion_r1002706902
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfg_diag/default.nix b/pkgs/development/python-modules/cfg_diag/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      pytest
> +    ];
> +
> +    checkPhase = ''
> +      runHook preCheck
> +      PYTHONPATH="''${PYTHONPATH+''$PYTHONPATH:}$(pwd)/src" ${python.interpreter} -m pytest -v unit_tests
> +      runHook postCheck
> +    '';

This isn't really how tests are done for python packages. Did you try just adding `pytestCheckHook` to `checkInputs` and seeing if its default `checkPhase` works?

Specifically, one issue with this `checkPhase` is that it tests the non-installed source. `buildPythonPackage` actually redirects all `check*`-related attributes to `installCheck*` ones, and tests for python packages are supposed to test the _installed_ code.

`pytestCheckHook` attempts to do this automatically and works in most cases.
