From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Thu, 12 Nov 2020 21:52:46 +0000
Message-ID: <103501.rc522449211@nixpkgs.nixlore.dev>
In-Reply-To: <103501.patch.be7609972244@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev> <103501.patch.be7609972244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#discussion_r522449211
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -483,8 +483,9 @@ activatePackage() {
>      # the transition, we do include everything in thatcase.
>      #
>      # TODO(@Ericson2314): Don't special-case native compilation
> -    if [[ ( -z "${strictDeps-}" ||  "$hostOffset" -le -1 ) && -d "$pkg/bin" ]]; then

we may still want `-d $pkg/bin`. IIRC we get tons more in PATH without it, which can subtly break things that don't expect so long of a path
