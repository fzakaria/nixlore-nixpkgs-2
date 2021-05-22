From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Sat, 22 May 2021 11:57:10 +0000
Message-ID: <123989.rc637394881@nixpkgs.nixlore.dev>
In-Reply-To: <123989.patch.602b5f8747e6@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev> <123989.patch.602b5f8747e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#discussion_r637394881
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -52,6 +52,11 @@ if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "${NIX_STORE:-}"
>                  # Using a dynamic linker for static binaries can lead to crashes.
>                  # This was observed for rust binaries.
>                  setDynamicLinker=0
> +                if [[ "$p" = -static-pie ]]; then
> +                    # At least glibc does not support RPATH in static binaries:
> +                    # https://github.com/bminor/glibc/blob/49e182c7376b0fa30c18d0b7003a8e84624494c0/elf/get-dynamic-info.h#L141
> +                    NIX_DONT_SET_RPATH_@suffixSalt@=1

I am still waiting for the stdenv rebuild to check if this works.
