From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 13:24:31 +0000
Message-ID: <139514.rc717573071@nixpkgs.nixlore.dev>
In-Reply-To: <139514.patch.5aa50bfbb4e4@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.patch.5aa50bfbb4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r717573071
X-GitHub-Login: andychu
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

Is this equivalent to the original?  I have a hard time seeing how it could be, although I didn't read all the code

Also I usually like to write these conditions like

    (( -1 <= h && h <= 1 ))

So it's like [lower bound, var, var, upper bound]
