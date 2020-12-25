From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Fri, 25 Dec 2020 21:21:15 +0000
Message-ID: <107596.rc548912840@nixpkgs.nixlore.dev>
In-Reply-To: <107596.patch.61bbbcd1af1c@nixpkgs.nixlore.dev>
References: <107596@nixpkgs.nixlore.dev> <107596.patch.61bbbcd1af1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107596#discussion_r548912840
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -63,6 +69,11 @@ extraBefore=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
>  if [ -z "${NIX_LDFLAGS_SET_@suffixSalt@:-}" ]; then
>      extraAfter+=($NIX_LDFLAGS_@suffixSalt@)
>      extraBefore+=($NIX_LDFLAGS_BEFORE_@suffixSalt@)
> +    # By adding dynamic linker to extraBefore we allow the users set their
> +    # own dynamic linker as NIX_LD_FLAGS will override earlier set flags
> +    if [[ "$setDynamicLinker" = 1 && -n "$NIX_DYNAMIC_LINKER_@suffixSalt@" ]]; then

This now checks if a linker is present for the selected cc-wrapper. This was not the case before and broke darwin.
