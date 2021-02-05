From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 05 Feb 2021 12:34:43 +0000
Message-ID: <105910.rc570937184@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r570937184
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -7,7 +7,7 @@ case "$1" in
>      ;;
>    --hash|--revision)
>      if ! [[ @revision@ =~ ^[0-9a-f]+$ ]]; then
> -      echo "$0: Nixpkgs commit hash is unknown"
> +      echo "$0: Nixpkgs commit hash is unknown" >&2

I am not sure, if it is okay to redirect this to `stderr`
