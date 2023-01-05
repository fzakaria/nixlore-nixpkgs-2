From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 23:10:44 +0000
Message-ID: <209063.rc1062971193@nixpkgs.nixlore.dev>
In-Reply-To: <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1062971193
X-GitHub-Login: ghost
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

Building gcc twice is going to slow down `staging` rebuilds... there is no parallelism at this point in the build graph because everything depends on stdenv.  @vcunat are you okay with this?
