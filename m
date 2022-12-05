From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Mon, 05 Dec 2022 22:59:07 +0000
Message-ID: <194475.rc1040191105@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.4e46bb72be9b@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.4e46bb72be9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1040191105
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -261,11 +261,12 @@ else let
> [...]
> -      ["meta" "passthru" "pos"
> +     (["meta" "passthru" "pos"
>         "checkInputs" "installCheckInputs"
>         "__darwinAllowLocalNetworking"
>         "__impureHostDeps" "__propagatedImpureHostDeps"
> -       "sandboxProfile" "propagatedSandboxProfile"])
> +       "sandboxProfile" "propagatedSandboxProfile"
> +       "intermediateArgs"] ++ (attrs.intermediateArgs or [])))

Could we pick a more descriptive name here?  Once chosen, it's hard to change this.

The purpose of this is to indicate which attributes should *not* become part of the builder's environment.  So we should pick a name that makes that purpose obvious to the reader without having to open `make-derivation.nix` in order to figure it out.  Something like `removeFromBuilderEnv` or `filterFromDerivation` or `notEnvVars` or something else entirely.
