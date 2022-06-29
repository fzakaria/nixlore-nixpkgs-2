From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 29 Jun 2022 11:39:55 +0000
Message-ID: <175649.rc909524431@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc909507440@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc909507440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r909524431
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

(I've tried to change `mkPythonPackage` to `pythonBasePackage.overrideAttrs`, where `pythonBasePackage` has the python packaging logic, but got blocked on the inability to control which arguments become an actual part of the derivation and how. I don't have proof that my proposal is sufficient, but it must be close.)
