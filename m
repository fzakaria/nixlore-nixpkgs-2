From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsync: Fix `enable*` options breaking build if disabled
Date: Tue, 14 Feb 2023 14:38:53 +0000
Message-ID: <152354.rc1105911431@nixpkgs.nixlore.dev>
In-Reply-To: <152354.patch.11997b6739e9@nixpkgs.nixlore.dev>
References: <152354@nixpkgs.nixlore.dev> <152354.patch.11997b6739e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152354#discussion_r1105911431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -43,7 +43,22 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  # Work around issue with cross-compilation:
> +  #     configure.sh: error: cannot run test program while cross compiling
> +  # Remove once 3.2.4 or more recent is released.
> +  # The following PR should fix the cross-compilation issue.
> +  # Test using `nix-build -A pkgsCross.aarch64-multiplatform.rsync`.
> +  # https://github.com/WayneD/rsync/commit/b7fab6f285ff0ff3816b109a8c3131b6ded0b484
> +  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--enable-simd=no"

Sounds like we want to use canExecute here
