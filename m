From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 23 Nov 2021 17:45:38 +0000
Message-ID: <146058.rc755373084@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc754790194@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc754790194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r755373084
X-GitHub-Login: veehaitch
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

> Maybe it's most idiomatic to use `fetchurl` to fetch the `sgx_ippcp.h` file from the original source were you created the patch from?

See https://github.com/NixOS/nixpkgs/pull/146058/commits/406fb9b14db226fed9b49d6e95b0373683b2a586.
