From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 06 Dec 2022 00:02:17 +0000
Message-ID: <194475.rc1040241997@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1040196533@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1040196533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1040241997
X-GitHub-Login: amesgen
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

Yeah, you raise a good point here and in https://github.com/NixOS/nixpkgs/pull/194475#pullrequestreview-1205428148 above. I can rewrite it in the style you are suggesting here, as there are no existing review threads etc. that would be invalidated by this. WDYT?
