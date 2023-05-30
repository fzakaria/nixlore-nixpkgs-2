From: "ivanbakel" <ivanbakel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskellPackages.basement`: fix build on `i686-linux`
Date: Tue, 30 May 2023 09:36:00 +0000
Message-ID: <234433.rc1210010325@nixpkgs.nixlore.dev>
In-Reply-To: <234433.rc1208411522@nixpkgs.nixlore.dev>
References: <234433@nixpkgs.nixlore.dev> <234433.rc1208411522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234433#discussion_r1210010325
X-GitHub-Login: ivanbakel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -209,6 +209,22 @@ self: super: {
> [...]
> +  # all the GHC versions we want to fix. So the actual patch file is modified
> +  # to also affect those other versions.
> +  #
> +  # The patch applies, but does not compile, on non-32-bit systems.
> +  #
> +  # This patch can be removed once the above issue is closed and the fix is
> +  # available on Hackage (and Nixpkgs.)
> +  basement = if pkgs.stdenv.isi686

Frankly, I'm not sure either. I believe that this patch should actually apply on all `i686` systems, since the compilation issue is about a module which is exposed based on system word size (and that's OS-independent.)

Perhaps the patch should apply to all 32-bit architectures, and not just `i686`, but
  1. I don't know if any others are supported
  2. I wouldn't be able to test them if they were
