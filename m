From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Wed, 02 Aug 2023 12:46:21 +0000
Message-ID: <244727.rc1281854202@nixpkgs.nixlore.dev>
In-Reply-To: <244727.rc1281838633@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev> <244727.rc1281838633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#discussion_r1281854202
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

Plus, you say in the review comment:

> Why can't we use the patch that (according to upstream's bugtracker) "was merged"?

As explained in the Nix file: https://github.com/NixOS/nixpkgs/pull/244727/files#diff-08eafc326951de5ee5ca50ad84a9b7b0668560086eb24c328dd270bea4db9bf4R57-R59

We cannot reuse as-is the patch, if you look at the delta, you will see that I only drop the `.gitmodules` part because fetchFromGitHub has no support for patching the git submodules section and applying this change while downloading the submodules, if this is not clear why this is non-trivial, I can make it clearer.
