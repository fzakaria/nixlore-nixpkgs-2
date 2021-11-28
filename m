From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Sun, 28 Nov 2021 21:42:20 +0000
Message-ID: <147272.rc757955126@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r757955126
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -519,16 +537,15 @@ fi
> [...]
>      fi
>  fi
> 
>  if [ "$action" = build-vm -o "$action" = build-vm-with-bootloader ]; then
> -    cat >&2 <<EOF
> -
> -Done.  The virtual machine can be started by running $(echo $pathToConfig/bin/run-*-vm)
> +    msgPipe <<EOF

Why not use `msg` here as well? Then we won't need `msgPipe`.
