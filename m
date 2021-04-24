From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 16:56:16 +0000
Message-ID: <120534.rc619682618@nixpkgs.nixlore.dev>
In-Reply-To: <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619682618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -512,3 +512,73 @@ If you do need to do create this sort of patch file, one way to do so is with gi
> [...]
>      $ git diff > nixpkgs/pkgs/the/package/0001-changes.patch
>      ```
> +
> +## Package tests {#sec-package-tests}
> +
> +Tests are important to ensure quality and make reviews and automatic updates easy.
> +
> +Nix package tests are a lightweight alternative to [NixOS module tests](https://nixos.org/manual/nixos/stable/#sec-nixos-tests). They can be used to create simple integration tests for packages while the module tests are used to test services or programs with a graphical user interface on a NixOS VM. Unittests that are included in the source code of a package should be executed in the `checkPhase`.

> module tests are used to test services or programs with a graphical user interface on a NixOS VM

We can handle graphical test just fine using Xvfb. The NixOS tests are primarily integration tests that depend on other services or to test NixOS modules themselves. `passthru.tests` should really be preferred whenever possible since the NixOS tests really are heavy.
