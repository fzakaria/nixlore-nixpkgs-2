From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.{shiny, rsconnect_*}: init
Date: Tue, 22 Jul 2025 21:19:40 +0000
Message-ID: <231189.rc2223848779@nixpkgs.nixlore.dev>
In-Reply-To: <231189.rc1495413738@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev> <231189.rc1495413738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189#discussion_r2223848779
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsconnect-jupyter/default.nix b/pkgs/development/python-modules/rsconnect-jupyter/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    mock
> +  ];
> +
> +  # Disable test_managers which import asyncmock, now defunct
> +  # can reenable once upstream updates
> +  checkPhase = ''
> +    runHook preCheck
> +    pytest tests/ --ignore=tests/test_managers.py

Note that `pytestFlagsArray` is deprecated in favor of `pytestFlags` as well as `(enabled|disabled)TestPaths`, `(enabled|disabled)TestMarks`, and `(enabled|disabled)Tests`.

The relevant specification is
```nix
{
  nativeCheckInputs = [
    pytestFlagsArray
    # Something else
  ];

  enabledTestPaths = [
    "tests/"
  ];

  disabledTestPaths = [
    "tests/test_managers.py"
  ];
}
```
