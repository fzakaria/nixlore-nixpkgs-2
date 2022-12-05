From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Mon, 05 Dec 2022 23:57:05 +0000
Message-ID: <194475.rc1040238654@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1040191105@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1040191105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1040238654
X-GitHub-Login: amesgen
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

Good point, will go with `removeFromBuilderEnv` for now :+1:
