From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: if targetPlatform.isMips: apply patchelf/pull/380
Date: Sun, 19 Jun 2022 15:36:29 +0000
Message-ID: <178207.rc901124246@nixpkgs.nixlore.dev>
In-Reply-To: <178207.patch.12618e79868f@nixpkgs.nixlore.dev>
References: <178207@nixpkgs.nixlore.dev> <178207.patch.12618e79868f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178207#discussion_r901124246
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -15,6 +15,18 @@ stdenv.mkDerivation rec {
> [...]
> +    # These patches fix a MIPS-specific bug in patchelf; we want Hydra
> +    # to generate a bootstrap-files tarball for MIPS that includes
> +    # this fix.  The patches below can be dropped on the next version bump.
> +    lib.optionals stdenv.targetPlatform.isMips [
> +      # https://github.com/NixOS/patchelf/pull/380/commits/820da7be8d1e1a49c4831dcb3800ed3b9f11e8a6
> +      ./patches/820da7be8d1e1a49c4831dcb3800ed3b9f11e8a6.patch
> +      # https://github.com/NixOS/patchelf/pull/380/commits/8db45c6a0c1a4dbbd492ac7fb59c1bca9460fe3e
> +      ./patches/8db45c6a0c1a4dbbd492ac7fb59c1bca9460fe3e.patch

You can use https://github.com/NixOS/patchelf/pull/380.patch for a single combined diff.
