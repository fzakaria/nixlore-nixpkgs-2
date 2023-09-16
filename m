From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Account for NIX_LDFLAGS and NIX_CFLAGS_LINK in linkType
Date: Sat, 16 Sep 2023 09:11:58 +0000
Message-ID: <253116.rc1327936285@nixpkgs.nixlore.dev>
In-Reply-To: <253116.patch.e08ce498f03f@nixpkgs.nixlore.dev>
References: <253116@nixpkgs.nixlore.dev> <253116.patch.e08ce498f03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253116#discussion_r1327936285
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -175,6 +174,7 @@ extraAfter=(${hardeningCFlagsAfter[@]+"${hardeningCFlagsAfter[@]}"} $NIX_CFLAGS_
>  extraBefore=(${hardeningCFlagsBefore[@]+"${hardeningCFlagsBefore[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@)
>  
>  if [ "$dontLink" != 1 ]; then
> +    linkType=$(checkLinkType $NIX_LDFLAGS_BEFORE_@suffixSalt@ "${params[@]}" ${NIX_CFLAGS_LINK_@suffixSalt@:-} $NIX_LDFLAGS_@suffixSalt@)

This doesn't look quite right to me — if `linkType` contains other flags, checks like this one below won't make sense:

```bash
    if [[ "$linkType" == dynamic && -n "$NIX_DYNAMIC_LINKER_@suffixSalt@" ]]; then
```
