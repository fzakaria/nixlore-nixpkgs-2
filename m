From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Thu, 12 Nov 2020 23:41:02 +0000
Message-ID: <103501.rc522507860@nixpkgs.nixlore.dev>
In-Reply-To: <103501.rc522449211@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev> <103501.rc522449211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#discussion_r522507860
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -483,8 +483,9 @@ activatePackage() {
>      # the transition, we do include everything in thatcase.
>      #
>      # TODO(@Ericson2314): Don't special-case native compilation
> -    if [[ ( -z "${strictDeps-}" ||  "$hostOffset" -le -1 ) && -d "$pkg/bin" ]]; then

Both are taken care of by `addToSearchPath`.

> The removal of ` && -d "$pkg/bin"` is ok, because this optimization is
already performed by `addToSearchPath`.
