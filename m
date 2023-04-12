From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 12 Apr 2023 06:18:16 +0000
Message-ID: <194475.rc1163670441@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.4e46bb72be9b@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.4e46bb72be9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1163670441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -273,8 +273,10 @@ else let
>         "checkInputs" "installCheckInputs"
>         "__darwinAllowLocalNetworking"
>         "__impureHostDeps" "__propagatedImpureHostDeps"
> -       "sandboxProfile" "propagatedSandboxProfile"]
> -       ++ lib.optional (__structuredAttrs || envIsExportable) "env"))
> +       "sandboxProfile" "propagatedSandboxProfile"
> +       "removeFromBuilderEnv"]

With `__structuredAtts` the arguments passed to `mkDerivation` will not end up in the environment so this will become redundant.
