From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 29 Jun 2022 11:18:16 +0000
Message-ID: <175649.rc909507440@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r909507440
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

Now that we have `env`, ~shouldn't we use `attrs` to define environment variables?~ Is it really a good idea to pass _everything_ to `derivation` and define environment variables through `attrs`?

This out-of-place list of variables is another symptom of the multi-purposing problem. See https://github.com/NixOS/nixpkgs/pull/175649/files#r909504287
