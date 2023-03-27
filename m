From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 20:04:10 +0000
Message-ID: <169116.rc1149736548@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148145533@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148145533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149736548
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -119,9 +124,11 @@ in
>      sshdCfg = config.services.openssh;
>  
>      sshdConfig = ''
> +      UsePAM no
>        Port ${toString cfg.port}
>  
>        PasswordAuthentication no
> +      AuthorizedKeysFile %h/.ssh/authorized_keys %h/.ssh/authorized_keys2 /etc/ssh/authorized_keys.d/%u

@oddlama that was just copied [from the stage 2 configuration](https://github.com/NixOS/nixpkgs/blob/482c735228dff6161fd8616a471876d11eb066b8/nixos/modules/services/networking/ssh/sshd.nix#L539). If it should be removed, should it be removed from there as well?
