From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sat, 12 Aug 2023 03:50:37 +0000
Message-ID: <234615.rc1292039976@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1291860051@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1291860051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1292039976
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,245 @@
> [...]
> +    if [[ -d ${file} ]]; then
> +      echo "Dconf DB should be a file but a directory is provided: ${file}"
> +      exit 1
> +    fi
> +
> +    echo "file-db:${file}" > profile
> +    DCONF_PROFILE=$(pwd)/profile dconf dump / > dump 2> error
> +    if [[ ! -s output ]] && [[ -s error ]]; then

Yes, the database can be empty but looks like it makes no sense to add an empty database.
