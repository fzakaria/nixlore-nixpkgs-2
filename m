From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sfepy: 2022.1 -> 2022.3
Date: Mon, 09 Jan 2023 20:28:06 +0000
Message-ID: <203386.rc1065077628@nixpkgs.nixlore.dev>
In-Reply-To: <203386.patch.b754b1a6aac4@nixpkgs.nixlore.dev>
References: <203386@nixpkgs.nixlore.dev> <203386.patch.b754b1a6aac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203386#discussion_r1065077628
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scooby/default.nix b/pkgs/development/python-modules/scooby/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-scD/uuAtepatt8Yn7b6PJMfSj9AT7iOy0HuVHyVvEhk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +

Consider adding `pythonImportsCheck` especially since `PyPI` uploads often don't contain a test suite (`pytestCheckHook` errors if there are no tests but otherwise `checkPhase` is silently a no-op).
