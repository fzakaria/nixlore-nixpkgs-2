From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Wed, 24 Nov 2021 03:05:42 +0000
Message-ID: <146058.rc755668418@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc754790194@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc754790194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r755668418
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

Oh thanks for going through the effort for this different approach. I think it makes it easier to quickly double check that the header is the expected one, but perhaps that is just a personal preference. Either way, I like the new approach, and agree with you that either way it is temporary as we would prefer upstream to take proper care of this. :+1:
