From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Wed, 16 Mar 2022 14:38:35 +0000
Message-ID: <153981.rc828086693@nixpkgs.nixlore.dev>
In-Reply-To: <153981.patch.c1bc8de9e3f1@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev> <153981.patch.c1bc8de9e3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#discussion_r828086693
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -345,6 +335,28 @@ if [[ -n $flake ]]; then
>      fi
>  fi
>  
> +tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)

Also move `cleanup()` and `trap` here. Otherwise the temporary directory won't be removed on reexec.
