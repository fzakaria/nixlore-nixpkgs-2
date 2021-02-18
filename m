From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maturin, python3Packages.setuptools-rust: add passthru test
Date: Thu, 18 Feb 2021 19:08:13 +0000
Message-ID: <113566.rc578677738@nixpkgs.nixlore.dev>
In-Reply-To: <113566.rc578672634@nixpkgs.nixlore.dev>
References: <113566@nixpkgs.nixlore.dev> <113566.rc578672634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113566#discussion_r578677738
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/maturin/pyo3-test/generic.nix b/pkgs/development/tools/rust/maturin/pyo3-test/generic.nix
> @@ -0,0 +1,45 @@
> [...]
> +{ lib
> +, fetchFromGitHub
> +, python3Packages
> +, rustPlatform
> +
> +, nativeBuildInputs
> +
> +, buildAndTestSubdir ? null

Then `generic.nix` wouldn't work from the `setuptools-rust` test, since it does not pass (or require) `buildAndTestDir`.
