From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 23:20:09 +0000
Message-ID: <169116.rc1149876199@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148145533@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148145533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149876199
X-GitHub-Login: mweinelt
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

Let's keep it around, I don't expect it to just be removed after it has been kept for 20 years.
