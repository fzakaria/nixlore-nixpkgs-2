From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Wed, 11 Jan 2023 13:16:45 +0000
Message-ID: <209063.rc1066981002@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062971193@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062971193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1066981002
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -109,12 +106,13 @@ let
> [...]
> -
> +  # The bootstrap process proceeds in several steps. Our high-level plan
> +  # is the following:
> +  #
> +  # - build binutils with bootstrapTools
> +  # - build gcc with bootstrapTools
> +  # - build glibc with bootstrapTools + gcc from nixpkgs (embed libgcc_s.so.1)
> +  # - build gcc with nixpkgs toolchain

> As the boostrapTools version is v9 it does not know those architectures

You mean `boostrapTools` is on `gcc-8` and it might not be enough to generate the code for `-v3`? It depends. If `gcc-8` supports `-mavx2`, `-mmovbe` and friends that might be good enough. Worth checking by trying to build a simple program.

But generally yes, you need to make sure not to pass unsupported flags to `gcc`.

Another note: it should be fine to mix code from a default ISA implied by `gcc` and fresh `v3` set that adds extra instructions on top. No need to do anything beyond the bootstrap .
