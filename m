From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirt: Do not add autostart network
Date: Thu, 18 Aug 2022 02:38:37 +0000
Message-ID: <186358.rc948598160@nixpkgs.nixlore.dev>
In-Reply-To: <186358.patch.2218e27289b2@nixpkgs.nixlore.dev>
References: <186358@nixpkgs.nixlore.dev> <186358.patch.2218e27289b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186358#discussion_r948598160
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -293,7 +293,7 @@ in
>          # Copy default libvirt network config .xml files to /var/lib
>          # Files modified by the user will not be overwritten
>          for i in $(cd ${cfg.package}/var/lib && echo \
> -            libvirt/qemu/networks/*.xml libvirt/qemu/networks/autostart/*.xml \

We could just check if `libvirt/qemu/networks/autostart/` exists and if it does not, create and prepopulate it with the link to the default network. This would fix the initial setup.
