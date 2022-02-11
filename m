From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Don't pass `--impure` to realization when building flake remotely and impurely
Date: Fri, 11 Feb 2022 10:20:42 +0000
Message-ID: <153583.rc804519122@nixpkgs.nixlore.dev>
In-Reply-To: <153583.patch.cc24ae89dbc1@nixpkgs.nixlore.dev>
References: <153583@nixpkgs.nixlore.dev> <153583.patch.cc24ae89dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153583#discussion_r804519122
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -247,6 +247,8 @@ nixFlakeBuild() {
>                  local k="$1"; shift 1
>                  evalArgs+=("$i" "$j" "$k")
>                  ;;
> +              --impure) # We don't want this in buildArgs

suggestion: explain *why* we don't want this in buildArgs, perhaps: "impure is only for eval, nix-store doesn't know this flag so don't want it in buildArgs"?
