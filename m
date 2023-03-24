From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 24 Mar 2023 23:38:35 +0000
Message-ID: <169116.rc1148145533@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1148145533
X-GitHub-Login: oddlama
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

To my knowledge, the use of `authorized_keys2` has been [deprecated since 2001](http://marc.info/?l=openssh-unix-dev&m=100508718416162&w=2). Is there a rationale for including it here?

From a holistic viewpoint one might even argue that only `/etc/ssh/authorized_keys.d/%u` should be included since that's the only required option to make this module work.
