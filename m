From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Fri, 06 Jan 2023 11:50:59 +0000
Message-ID: <209063.rc1063377365@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062971193@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062971193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063377365
X-GitHub-Login: vcunat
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

I know, I've been following this.  It seems worth building gcc twice, as it should address quite a lot of issues.  The slow-down is mainly for development of stdenv-rebuilding stuff (and bisection); on Hydra there's way more weight on the total amount of work over _all_ packages and that won't change noticeably.

We can instead try making the bootstrap process a bit less slow than in the first version of this PR, partially inside this PR (or the same staging-next iteration).
