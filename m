From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 12:20:07 +0000
Message-ID: <241741.rc1257253142@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1257253142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, stdenv, zig }:
> +argsFun:
> +
> +let
> +  wrapDerivation = f:
> +    stdenv.mkDerivation (finalAttrs:
> +      f (lib.toFunction argsFun finalAttrs)

When you change `f` to be an overlay, the composition here becomes a lot like `lib.extends`, except the first layer doesn't take a `prev` argument.
I think we could use a helper for this.
