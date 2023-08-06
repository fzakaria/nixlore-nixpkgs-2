From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Sun, 06 Aug 2023 23:56:27 +0000
Message-ID: <244727.rc1285279754@nixpkgs.nixlore.dev>
In-Reply-To: <244727.rc1281838633@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev> <244727.rc1281838633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#discussion_r1285279754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -46,13 +54,35 @@ edk2 = buildStdenv.mkDerivation {
> [...]
> +    # Update the OpenSSL used APIs to 1.1.1t in EDK2…
> +    # OpenSSL3 PoC exist: https://patchew.org/EDK2/cover.1679026329.git.yi1.li@intel.com/
> +    # Unvendor only when OpenSSL3 support lands otherwise fix everything that breaks, I guess?
> +    patches = [
> +      # This patch has been reflowed for nixpkgs usage.
> +      # It drops submodule modification.
> +      # As the patch is too big for in-tree inclusion, we decided to web archive it
> +      # and fetch it.

> Thanks to a @ncfavier tip, I discovered I just needed to bust the SRI hash to get the exclusion right because of the classical phenomena.

Yeah that drives me nuts.  The fix is #188587 but it needs Nix>=2.12 and `impure-derivations`, which require `ca-derivations`, which is an irreversible upgrade to `/nix/store`, so it's going to be a while.
