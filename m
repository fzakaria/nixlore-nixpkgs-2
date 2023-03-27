From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 20:11:15 +0000
Message-ID: <169116.rc1149742800@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148171595@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148171595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149742800
X-GitHub-Login: ElvishJerricco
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

This code is for the scripted initrd, not the systemd initrd. It isn't run with systemd initrd enabled. It's there to set up the `/etc/shells` and `/etc/passwd` files for the scripted initrd. The reason it appears in the diff of this PR is that the `shell` value has been abstracted out into a variable; `boot.initrd.network.shell` is not supported by the systemd initrd in this PR, so the value has been abstracted out into a variable to enable a clear error message about it.
