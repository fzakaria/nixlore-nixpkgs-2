From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contributing: Explain how to run common tests
Date: Mon, 19 Jun 2023 10:55:41 +0000
Message-ID: <238501.rc1233889351@nixpkgs.nixlore.dev>
In-Reply-To: <238501.patch.96299edd4cac@nixpkgs.nixlore.dev>
References: <238501@nixpkgs.nixlore.dev> <238501.patch.96299edd4cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238501#discussion_r1233889351
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -61,6 +61,15 @@ Pull requests should not be squash merged in order to keep complete commit messa
> [...]
>  
> +## Testing changes
> +
> +To run the main types of tests locally:
> +
> +- Run [NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests) with `nix-build nixos/tests/NAME.nix`, where `NAME` is the name of a specific test file
> +- Run [global package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests) with `nix-build --attr PACKAGE pkgs/test/default.nix`, where `PACKAGE` is the package name
> +- Run package-internal tests with `nix-build --attr pkgs.PACKAGE.passthru.tests`

This should probably be at the top of the list, with some note that this is the most common thing.
```suggestion
- Run package-internal tests with `nix-build -A pkgs.PACKAGE.passthru.tests`
```
