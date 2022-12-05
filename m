From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Mon, 05 Dec 2022 23:06:40 +0000
Message-ID: <194475.rc1040196533@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1040196533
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

In the future, for big refactors like this, it would make them easier to review if you "rebuilt" the `args` attrset up at the top of the file (taking values from `finalAttrs` instead of `args` of course).  Then you could make tiny easy-to-approve changes to lines like this, simply inserting `(argsRebuilt)` after `inherit`.
