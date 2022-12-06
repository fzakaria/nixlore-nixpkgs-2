From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 06 Dec 2022 20:44:16 +0000
Message-ID: <194475.rc1041440412@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1040196533@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1040196533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1041440412
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -15,61 +15,50 @@
> [...]
> -      inherit src srcs sourceRoot unpackPhase cargoUpdateHook;
> -      name = cargoDepsName;
> +      src = finalAttrs.src or "";
> +      srcs = finalAttrs.srcs or null;
> +      sourceRoot = finalAttrs.sourceRoot or null;
> +      unpackPhase = finalAttrs.unpackPhase or null;
> +      cargoUpdateHook = finalAttrs.cargoUpdateHook or "";
> +      # Name for the vendored dependencies tarball

Your call.  The cleanup in your d16ba39 was enough that I was able to get through the diff without losing track of what was going on.
