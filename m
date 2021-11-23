From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 23 Nov 2021 04:01:49 +0000
Message-ID: <146058.rc754790194@nixpkgs.nixlore.dev>
In-Reply-To: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r754790194
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -19,59 +18,63 @@
> [...]
> -      ./linux/installer/common/sdk/createTarball.sh \
> -      ./linux/installer/common/sdk/install.sh
> +    # https://github.com/intel/linux-sgx/pull/730
> +    substituteInPlace buildenv.mk --replace '/bin/cp' 'cp'
> +
> +    # https://github.com/intel/linux-sgx/pull/752
> +    ln -s "$src/external/epid-sdk/ext/ipp/include/sgx_ippcp.h" \
> +          'external/ippcp_internal/inc/sgx_ippcp.h'

Cool! I did not know that the missing header file was under this `external/epid-sdk`.

Just wish to note here that doing `diff` between this `external/epid-sdk/ .../sgx_ippcp.h` and the one that is packaged in "Prebuilt Optimized Libraries Binaries" at https://01.org/intel-softwareguard-extensions/downloads/intel-sgx-linux-2.14-release, does not match. After inspection, it can be seen that it's only the formatting and comments that differ. 

However, it appears that this `external/epid-sdk/ext/ipp/` is not kept up-to-date. It has not been updated since release 2.13.3, and in the case of 2.14, it may just happen that we're lucky that the header file (`sgx_ippcp.h`) did not change, but it does in 2.15. I do not know what is the significance of these changes, but just wish to point out that this approach may be somewhat fragile, as future updates to the derivation for newer sgx sdk versions, will require a different approach if the source repo (intel/linux-sgx) is not updated to match what is published/packaged by Intel.

It would be best to see with Intel, to make sure that they keep the header file in sync with what they publish for download. Opened and issue: https://github.com/intel/linux-sgx/issues/759.

In the meantime, it seems to me that sticking to the patch/commit/PR would be simpler, and easier to double-check if needed, but I don't mind if you prefer the newer proposed approach. :)
