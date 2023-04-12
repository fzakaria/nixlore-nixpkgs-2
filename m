From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 12 Apr 2023 16:49:13 +0000
Message-ID: <194475.rc1164396365@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1164380283@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1164380283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1164396365
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -17,66 +17,56 @@
> [...]
> +      src = finalAttrs.src or "";
> +      srcs = finalAttrs.srcs or null;
> +      sourceRoot = finalAttrs.sourceRoot or null;
> +      preUnpack = finalAttrs.preUnpack or null;
> +      unpackPhase = finalAttrs.unpackPhase or null;
> +      # TODO using previousAttrs here as we otherwise trigger rebuilds for all
> +      # FOD fetcher users as finalAttrs.postUnpack is prefixed below.
> +      postUnpack = previousAttrs.postUnpack or null;

Attributes with `null` values are completely removed from the `.drv`, so this doesn't look like a mass rebuild to me.
