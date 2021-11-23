From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 23 Nov 2021 08:42:34 +0000
Message-ID: <146058.rc754897329@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc754790194@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc754790194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r754897329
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

Yes, I also inspected the diff of your patch and the version from `epid-sdk` and concluded that they match.

In the end, it doesn't really matter if we add the missing file (your approach) or if we copy/link it (my approach). Ultimately, both approaches are a patch and we have to keep it in sync with the corresponding versions. Therefore, it makes a lot of sense that you already opened upstream issues.

I'm not against using a patch. For the current version it just made sense to use the version we already have in the source derivation. I'm fine with going back to a patch but I'd prefer adding the patch file (i.e., check it in).

Maybe it's most idiomatic to use `fetchurl` to fetch the `sgx_ippcp.h` file from the original source were you created the patch from?
