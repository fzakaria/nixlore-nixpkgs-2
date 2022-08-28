From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.remi: init at 2022.7.27
Date: Sun, 28 Aug 2022 13:44:28 +0000
Message-ID: <188518.rc956731349@nixpkgs.nixlore.dev>
In-Reply-To: <188518.patch.40e6f6378e18@nixpkgs.nixlore.dev>
References: <188518@nixpkgs.nixlore.dev> <188518.patch.40e6f6378e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188518#discussion_r956731349
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remi/default.nix b/pkgs/development/python-modules/remi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  # We're unable to deselect "optional" integrations tests
> +  # with unpackaged libraries (pyepics)
> +  doCheck = false;

With `unittest` tests, it's possible to "disable" individual tests by using e.g. `substituteInPlace` to make them either not start with `test_` or `Test` (I tend to turn them into e.g. `dont_test_`), and `unittest` won't pick them up.
