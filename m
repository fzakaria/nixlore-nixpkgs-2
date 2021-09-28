From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 23:16:42 +0000
Message-ID: <139514.rc718031701@nixpkgs.nixlore.dev>
In-Reply-To: <139514.rc717573071@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.rc717573071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r718031701
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -429,16 +429,16 @@ findInputs() {
> [...]
> -        local -i hostOffsetNext="$mapOffsetResult"
> +        local hostOffsetNext
> +        mapOffset "$relHostOffset" hostOffsetNext
> 
>          # Ensure we're in bounds relative to the package currently
>          # being built.
> -        [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]] || continue
> +        (( hostOffsetNext <= 1 && hostOffsetNext >= -1 )) || continue

I note that the original has a bug, in that it fails to check that `hostOffsetNext` is a *whole word* of `allPlatOffsets`. This probably doesn’t matter for `allPlatOffsets` specifically, although the same bug is repeated later down at `[[ "$visitedPkgs" = *"$pkg"* ]]` where it might matter more.
