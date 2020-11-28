From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sat, 28 Nov 2020 02:51:54 +0000
Message-ID: <102341.rc531825666@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc531825379@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc531825379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r531825666
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
> @@ -130,7 +135,8 @@ in
>              --container-network-gateway=${cfg.ipv4.gateway.address} \
>              --container-network-dns-servers=${cfg.ipv4.dns} \
>              --use-rootfs-overlay \
> -            --privileged
> +            --privileged \
> +            --daemon

I did add it to avoid the warning but the process doesn't fork anyways, or at least doesn't exit.
