From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Sat, 20 Nov 2021 20:56:53 +0000
Message-ID: <121896.rc753713632@nixpkgs.nixlore.dev>
In-Reply-To: <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev> <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r753713632
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -541,4 +541,37 @@ rec {
> [...]
> +   *   version = "2.5";
> +   * };
> +   */
> +  testVersion =
> +    { package,
> +      command ? "${package.meta.mainProgram or package.pname or package.name} --version",
> +      version ? package.version,
> +    }: runCommand "test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''

Should I open a PR with a cosmetic change to `"${package.name}-test-version"` for the runCommand name?
