From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Wed, 29 Sep 2021 10:28:52 +0000
Message-ID: <139514.rc718373659@nixpkgs.nixlore.dev>
In-Reply-To: <139514.rc717573071@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.rc717573071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r718373659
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

You need the spaces on both sides, in case the match is on one of the ends: `[[ " $visitedPkgs " = *" $pkgs "* ]]`. Although an associative array would likely be a more appropriate data structure there.

`[[ -n "$var" ]]` throws an “unbound variable” error if `set -u` is in effect and `$var` is unset, while `[[ -n "${var:-}" ]]` evaluates to false but continues execution.
