From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Wed, 29 Sep 2021 14:20:16 +0000
Message-ID: <139514.rc718566167@nixpkgs.nixlore.dev>
In-Reply-To: <139514.rc717573071@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.rc717573071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r718566167
X-GitHub-Login: happysalada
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

Thanks a lot!

I agree on the associative array change, I just don't know how much work it's actually going to be.
