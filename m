From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 13:41:03 +0000
Message-ID: <121896.rc627429692@nixpkgs.nixlore.dev>
In-Reply-To: <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev> <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627429692
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -541,4 +541,31 @@ rec {
> [...]
> +   *   command = "KeY --help";
> +   *   # Wrong '2.5' version in the code. Drop on next version.
> +   *   version = "2.5";
> +   * };
> +   */
> +  testVersion =
> +    { package,
> +      command ? "${package.pname or package.name} --version",

We have a new `meta.mainProgram` on some packages, would that be useful here? It's for cases where the main application's name doesn't match the `pname`, e.g. `7z` in the `p7zip` package.
