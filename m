From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 06 Feb 2021 23:17:10 +0000
Message-ID: <105910.rc571501998@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r571501998
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -1,23 +1,36 @@
> [...]
> -      echo "$0: Nixpkgs commit hash is unknown"
> +      echo "$0: Nixpkgs commit hash is unknown" >&2
>        exit 1
>      fi
>      echo "@revision@"
>      ;;
> +  --configurationRevision)
> +    if ! [[ @configurationRevision@ =~ ^[0-9a-f]+$ ]]; then

Not quite the right check, since the configurationRevision could be set to arbitrary text (including uppercase letters). Maybe check if empty instead?
