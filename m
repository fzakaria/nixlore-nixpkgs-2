From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: clarify allowance of using toosl to autogenerate packages
Date: Tue, 18 Jul 2023 00:48:28 +0000
Message-ID: <243848.rc1266050968@nixpkgs.nixlore.dev>
In-Reply-To: <243848.rc1265561216@nixpkgs.nixlore.dev>
References: <243848@nixpkgs.nixlore.dev> <243848.rc1265561216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243848#discussion_r1266050968
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1514,11 +1514,10 @@ Note: There is a boolean value `lib.inNixShell` set to `true` if nix-shell is in
> [...]
> -community to help save time. No tool is preferred at the moment.
> -
> -- [nixpkgs-pytools](https://github.com/nix-community/nixpkgs-pytools)
> -- [poetry2nix](https://github.com/nix-community/poetry2nix)
> +Packages inside nixpkgs must use the `buildPythonPackage` or `buildPythonApplication` function,
> +because we can only provide security support for non-vendored dependencies.
> +However other tools exist in the community to help save time.
> +A list of available tools can be found in [awesome-nix](https://github.com/nix-community/awesome-nix#python).

I agree that describing nix-init is a good idea.
I believe that if more people see the documentation and use nix-init, it will reduce the review process for the following
1. misconfiguration of meta (especially license)
2. inconsistent parameter order
3. copying from other derivations and forgetting to update
4. forgetting parameters like format, pythonImportsCheck, etc.
5. wrong definition of optional-dependencies
6. formatting
