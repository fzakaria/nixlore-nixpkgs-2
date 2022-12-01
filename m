From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 01 Dec 2022 04:54:22 +0000
Message-ID: <166858.rc1036689941@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r1036689941
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -42,6 +14,47 @@ buildGoModule rec {
> [...]
> +    dnsmasq
> +    gnutar
> +    gzip
> +    iproute2
> +    iptables
> +    rsync
> +    squashfsTools
> +    xz

I suggest adding some more packages to this list

- `util-linux` I needed this to even create a VM instance, otherwise it errors trying to for `prlimit`
- `gptfdisk` VM extraction tries to use `sfdisk`
- `nftables` for firewall support when nftables is enabled
