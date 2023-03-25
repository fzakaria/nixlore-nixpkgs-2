From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sat, 25 Mar 2023 00:33:42 +0000
Message-ID: <169116.rc1148171595@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1148171595
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -177,8 +189,8 @@ in
>      '';
>  
>      boot.initrd.network.postCommands = ''
> -      echo '${cfg.shell}' > /etc/shells
> -      echo 'root:x:0:0:root:/root:${cfg.shell}' > /etc/passwd
> +      echo '${shell}' > /etc/shells
> +      echo 'root:x:0:0:root:/root:${shell}' > /etc/passwd

Is this line and the one below still necessary when systemd is enabled in the initrd? You already include a "full" /etc/passwd file in the initramfs via `boot.initrd.environment.etc."passwd"` in `initrd.nix` in that case. Can these files be added there instead or does this serve a special purpose?
