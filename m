From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix `separate-debug-info` with lld
Date: Mon, 27 Feb 2023 16:50:02 +0000
Message-ID: <218301.rc1119016599@nixpkgs.nixlore.dev>
In-Reply-To: <218301.patch.b41933a1be1e@nixpkgs.nixlore.dev>
References: <218301@nixpkgs.nixlore.dev> <218301.patch.b41933a1be1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218301#discussion_r1119016599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
> @@ -232,8 +232,11 @@ fi
> [...]
>  # Only add --build-id if this is a final link. FIXME: should build gcc
>  # with --enable-linker-build-id instead?
> +#
> +# Note: `lld` interprets `--build-id` to mean `--build-id=fast`; GNU ld defaults
> +# to SHA1.
>  if [ "$NIX_SET_BUILD_ID_@suffixSalt@" = 1 ] && ! (( "$relocatable" )); then
> -    extraAfter+=(--build-id)
> +    extraAfter+=(--build-id="${NIX_BUILD_ID_STYLE:-sha1}")

Is there some ld-wrapper doc we should update with NIX_BUILD_ID_STYLE?
