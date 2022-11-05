From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: mkSkeletonFromList: improve readability
Date: Sat, 05 Nov 2022 01:45:49 +0000
Message-ID: <180964.rc1014545665@nixpkgs.nixlore.dev>
In-Reply-To: <180964.rc1014416977@nixpkgs.nixlore.dev>
References: <180964@nixpkgs.nixlore.dev> <180964.rc1014416977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180964#discussion_r1014545665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -407,27 +407,29 @@ rec {
> [...]
> +      # cpu-kernel-environment
> +      if elemAt l 1 == "linux" ||
> +         elem (elemAt l 2) ["eabi" "eabihf" "elf" "gnu"]
> +      then {
> +        cpu    = elemAt l 0;
> +        kernel = elemAt l 1;
> +        abi    = elemAt l 2;
> +      } // lib.optionalAttrs (elemAt l 1 != "linux") {

I looked this over pretty carefully and am convinced it has no detectable effect, so I've included it in the PR.

The output of `mkSkeletonFromList` is always passed to `mkSystemFromSkeleton`, which will insert a `vendor.unknown` if the vendor field is missing and `!isDarwin && !isWindows`, which will always be the case if `(elemAt l 1 == "linux")`.

So removing the conditional has no visible effect, and is easier to read.

Thanks for noticing this!
