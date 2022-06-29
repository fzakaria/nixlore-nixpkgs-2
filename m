From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 29 Jun 2022 11:37:30 +0000
Message-ID: <175649.rc909522469@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc909507440@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc909507440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r909522469
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -259,13 +266,16 @@ else let
> [...]
>      (removeAttrs attrs
> -      ["meta" "passthru" "pos"
> +      (["meta" "passthru" "pos"
>         "checkInputs" "installCheckInputs"
>         "__darwinAllowLocalNetworking"
>         "__impureHostDeps" "__propagatedImpureHostDeps"
> -       "sandboxProfile" "propagatedSandboxProfile"])
> +       "sandboxProfile" "propagatedSandboxProfile"]

I suppose we could have three levels of `structuredAttrs`:
 - `structuredAttrs = false;`: status quo
 - `structuredAttrs = "lax";`: set `__structuredAttrs = true;` and cause all `attrs` to be `derivation` args according to the current expression
 - `structuredAttrs = true;`: set `__structuredAttrs = true;` and remove all effects of `attrs` attributes that aren't known `mkDerivation` parameters, making them local variables that are only accessible to `overrideAttrs`, which is currently a missing feature. I.e, conditionally change this from `removeAttrs attrs x // y` to effectively `y`.

This change will allow `mkPythonPackage` and similar functions to be defined in terms of `overrideAttrs` when the migration to `structuredAttrs` is complete, simplifying their code and removing the need for language-specific `overrideAttrs`-like functions.
