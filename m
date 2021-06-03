From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: Introduce ldflags argument
Date: Thu, 03 Jun 2021 23:39:00 +0000
Message-ID: <125520.rc645196825@nixpkgs.nixlore.dev>
In-Reply-To: <125520.patch.764d1c0382c2@nixpkgs.nixlore.dev>
References: <125520@nixpkgs.nixlore.dev> <125520.patch.764d1c0382c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125520#discussion_r645196825
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -153,7 +156,7 @@ let
>          echo "$d" | grep -q "\(/_\|examples\|Godeps\|testdata\)" && return 0
>          [ -n "$excludedPackages" ] && echo "$d" | grep -q "$excludedPackages" && return 0
>          local OUT
> -        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v -p $NIX_BUILD_CORES $d 2>&1)"; then
> +        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" ''${ldflags:+-ldflags="$ldflags"} -v -p $NIX_BUILD_CORES $d 2>&1)"; then

This should also be applied to `buildGoPackage` so they stay in sync.
