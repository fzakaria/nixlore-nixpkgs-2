From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use named ref
Date: Mon, 19 Jul 2021 22:49:41 +0000
Message-ID: <130591.rc672682850@nixpkgs.nixlore.dev>
In-Reply-To: <130591.rc672264508@nixpkgs.nixlore.dev>
References: <130591@nixpkgs.nixlore.dev> <130591.rc672264508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130591#discussion_r672682850
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -418,12 +417,12 @@ findInputs() {
> [...]
> -            local -i targetOffsetNext="$mapOffsetResult"
> +            local -i targetOffsetNext
> +            mapOffset "$relTargetOffset" targetOffsetNext
> 
>              # Once again, ensure we're in bounds relative to the
>              # package currently being built.
> -            [[ "${allPlatOffsets[*]}" = *"$targetOffsetNext"* ]] || continue
> +            (( hostOffsetNext <= 1 || hostOffsetNext >= -1 )) || continue

I did mess it up! :-)
