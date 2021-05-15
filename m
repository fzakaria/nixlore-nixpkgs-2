From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sat, 15 May 2021 14:49:53 +0000
Message-ID: <100871.rc632958151@nixpkgs.nixlore.dev>
In-Reply-To: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r632958151
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -82,6 +82,7 @@ in {
>        wantedBy = [ "default.target" ];
>  
>        serviceConfig = {
> +        # "" clears exec list (man systemd.service -> execStart)

This is such an obscure thing to do, seriously `systemd`... I had to read carefully to find that, and it seems it does not even apply to all list-type options.
https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=
