From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Wed, 02 Aug 2023 20:36:39 +0000
Message-ID: <244727.rc1282394827@nixpkgs.nixlore.dev>
In-Reply-To: <244727.rc1281838633@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev> <244727.rc1281838633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#discussion_r1282394827
X-GitHub-Login: RaitoBezarius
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

My intuition is that excludes requires `a/something` or `b/something`, I can do it via filterdiff, but I cannot reproduce it with `excludes` because I don't know what the normalized patch look like.
