From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 08:30:22 +0000
Message-ID: <209063.rc1063975917@nixpkgs.nixlore.dev>
In-Reply-To: <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063975917
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -109,12 +106,13 @@ let
> [...]
> -  # coreutils, GCC, etc.
> -
> +  # The bootstrap process proceeds in several steps. Our high-level plan
> +  # is the following:
> +  #
> +  # - build binutils with bootstrapTools
> +  # - build gcc with bootstrapTools
> +  # - build glibc with bootstrapTools + gcc from nixpkgs (embed libgcc_s.so.1)

@trofi, is there a motivation to rush this through?

Upthread, @K900 [suggested a reason for urgency](https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063969926), but I doubt that is the motivation for reasons [explained here](https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063975470) and the fact that there is no mention of aarch64 or `-moutline-atomics` in the commit message.

Are ARMv8.1+ atomics the justification for all the technical debt that this PR incurs?
