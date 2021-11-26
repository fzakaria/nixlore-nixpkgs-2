From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some nixos-rebuild lints
Date: Fri, 26 Nov 2021 02:56:18 +0000
Message-ID: <147449.rc757200461@nixpkgs.nixlore.dev>
In-Reply-To: <147449.rc757195929@nixpkgs.nixlore.dev>
References: <147449@nixpkgs.nixlore.dev> <147449.rc757195929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147449#discussion_r757200461
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -89,7 +90,7 @@ while [ "$#" -gt 0 ]; do
>          fi
>          if [ "$1" != system ]; then
>              profile="/nix/var/nix/profiles/system-profiles/$1"
> -            mkdir -p -m 0755 "$(dirname "$profile")"
> +            mkdir -m 0755 "$(dirname "$profile")"

Sorry, I didn't mean to push that change. I got rid of this locally but forgot to force push.

You're right, `-p` also doesn't fail if the directory already exists. We could easily fix that case, but I guess the original question of the intention re. ancestor directories still stands.
