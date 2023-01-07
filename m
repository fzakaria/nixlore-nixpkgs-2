From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 00:17:15 +0000
Message-ID: <209063.rc1063901856@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062971193@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062971193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063901856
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

> on Hydra there's way more weight on the total amount of work over _all_ packages

Oh, I didn't mean it would require adding more machines to the Hydra pool.  The issue isn't the total number of CPU cycles for a rebuild stdenv.  The issue is the *total number of wall-clock hours needed to rebuild stdenv*, regardless of how many builders you have.

This PR adds several serial stages to the bootstrap (derivations that can't be built in parallel with anything else), and some of those derivations (cough cough `gettext`) are effectively single-threaded builds that don't even make meaningful use of multiple cores.

> It seems worth building gcc twice,

Except that [we don't need to do that](https://github.com/NixOS/nixpkgs/pull/208478#issuecomment-1368737116) to get any of the benefits...
