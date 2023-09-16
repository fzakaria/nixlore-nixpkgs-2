From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Account for NIX_LDFLAGS and NIX_CFLAGS_LINK in linkType
Date: Sat, 16 Sep 2023 10:21:05 +0000
Message-ID: <253116.rc1327943285@nixpkgs.nixlore.dev>
In-Reply-To: <253116.rc1327936285@nixpkgs.nixlore.dev>
References: <253116@nixpkgs.nixlore.dev> <253116.rc1327936285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253116#discussion_r1327943285
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -175,6 +174,7 @@ extraAfter=(${hardeningCFlagsAfter[@]+"${hardeningCFlagsAfter[@]}"} $NIX_CFLAGS_
>  extraBefore=(${hardeningCFlagsBefore[@]+"${hardeningCFlagsBefore[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@)
>  
>  if [ "$dontLink" != 1 ]; then
> +    linkType=$(checkLinkType $NIX_LDFLAGS_BEFORE_@suffixSalt@ "${params[@]}" ${NIX_CFLAGS_LINK_@suffixSalt@:-} $NIX_LDFLAGS_@suffixSalt@)

`$linkType` does not contain flags, it is either `static`, `static-pie` or `dynamic` according to the output of [`checkLinkType()`](https://github.com/NixOS/nixpkgs/blob/697312fb824243bd7bf82d2a3836a11292614109/pkgs/build-support/wrapper-common/utils.bash#L138-L149).
