From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Wed, 02 Aug 2023 20:27:58 +0000
Message-ID: <244727.rc1282387760@nixpkgs.nixlore.dev>
In-Reply-To: <244727.rc1281838633@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev> <244727.rc1281838633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#discussion_r1282387760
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

Pushed a naive version with `excludes`, still fail with:

```
> applying patch /nix/store/ibzhl9qgac5n2gkd36zc28wgq33alj54-0021-Tweak-the-tools_def-to-support-cross-compiling.patch
       > patching file BaseTools/Conf/tools_def.template
       > Hunk #1 succeeded at 2294 (offset -5 lines).
       > Hunk #2 succeeded at 2326 (offset -5 lines).
       > applying patch /nix/store/lr9vyril0mwjs6w3ffyylfph6rgrnjlz-attachment.cgi?id=1330
       > patching file CryptoPkg/Library/OpensslLib/OpensslLib.inf
       > patching file CryptoPkg/Library/OpensslLib/OpensslLibAccel.inf
       > patching file CryptoPkg/Library/OpensslLib/OpensslLibCrypto.inf
       > patching file CryptoPkg/Library/OpensslLib/OpensslLibFull.inf
       > patching file CryptoPkg/Library/OpensslLib/OpensslLibFullAccel.inf
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/aes/aesni-mb-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/aes/aesni-sha1-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/aes/aesni-sha256-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/aes/aesni-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/aes/vpaes-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/modes/aesni-gcm-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/modes/ghash-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/sha/sha1-mb-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/sha/sha1-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/sha/sha256-mb-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/sha/sha256-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/sha/sha512-x86_64.S
       > patching file CryptoPkg/Library/OpensslLib/X64Gcc/crypto/x86_64cpuid.S
       > File CryptoPkg/Library/OpensslLib/openssl is not a regular file -- refusing to patch
       > 1 out of 1 hunk ignored -- saving rejects to file CryptoPkg/Library/OpensslLib/openssl.rej
```
