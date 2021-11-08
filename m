From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Mon, 08 Nov 2021 14:00:14 +0000
Message-ID: <144955.rc744750024@nixpkgs.nixlore.dev>
In-Reply-To: <144955.rc744672053@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev> <144955.rc744672053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#discussion_r744750024
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pur/default.nix b/pkgs/development/python-modules/pur/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      click = self.callPackage ../../../development/python-modules/click/7.nix { };
> +    };
> +  };
> +  inherit (py.pkgs) buildPythonPackage click pytestCheckHook;
> +in
> +

> As a workaround, is what I suggested here a valid alternative?

Sadly not because of this:

> This is not allowed in pythonPackages because python cannot mix multiple versions of the same package and things break in really strange ways when it happens.

I think we either need to convert this package to use `buildPythonApplication` (seems acceptable, since looking at the package at [PyPI](https://pypi.org/project/pur/) it doesn't seem that is meant to be used as an library) or mark it as broken (liking at the PR explaining the click version issue).
