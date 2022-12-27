From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 27 Dec 2022 20:40:51 +0000
Message-ID: <194475.rc1057905847@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1057905847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -86,22 +75,31 @@ let
> [...]
> +
> +  inherit cargoDeps;
>  
> -  cargoBuildType = buildType;
> +  buildAndTestSubdir = previousAttrs.buildAndTestSubdir or null;
> +
> +  cargoBuildType =
> +    assert buildType == "release" || buildType == "debug";

Can we move the assserts after the inputs? thats a bit cleaner than inlining them.
