From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] testers.testGraphical: add
Date: Wed, 26 Jan 2022 00:04:42 +0000
Message-ID: <156613.rc792221650@nixpkgs.nixlore.dev>
In-Reply-To: <156613.patch.c85244b676b1@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev> <156613.patch.c85244b676b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613#discussion_r792221650
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -814,4 +814,33 @@ rec {
> [...]
>        touch $out
>      '';
> +
> +  testGraphical =
> +    { package
> +    , command ? "${package.meta.mainProgram or package.pname or package.name}"
> +    , expectedText ? "File" # Very very common in menu bars.
> +    }: import ../../nixos/tests/make-test-python.nix ({ pkgs, ... }: {

You could use `pkgs.nixosTest`, which is a little bit faster to evaluate as it reuses the existing nixpkgs invocation.
