From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Don't pass `--impure` to realization when building flake remotely and impurely
Date: Fri, 11 Feb 2022 10:37:09 +0000
Message-ID: <153583.rc804531118@nixpkgs.nixlore.dev>
In-Reply-To: <153583.rc804519122@nixpkgs.nixlore.dev>
References: <153583@nixpkgs.nixlore.dev> <153583.rc804519122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153583#discussion_r804531118
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -247,6 +247,8 @@ nixFlakeBuild() {
>                  local k="$1"; shift 1
>                  evalArgs+=("$i" "$j" "$k")
>                  ;;
> +              --impure) # We don't want this in buildArgs

Oops. Guess I should be more awake when doing this. Fixed now.
