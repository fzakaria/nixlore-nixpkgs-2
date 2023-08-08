From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: added QEMU hook option
Date: Tue, 08 Aug 2023 04:10:23 +0000
Message-ID: <247679.rc1286574543@nixpkgs.nixlore.dev>
In-Reply-To: <247679.patch.f38bae46dbe2@nixpkgs.nixlore.dev>
References: <247679@nixpkgs.nixlore.dev> <247679.patch.f38bae46dbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247679#discussion_r1286574543
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -337,6 +345,17 @@ in
>            ln -s --force ${ovmfpackage}/FV/AAVMF_VARS.fd /run/${dirName}/nix-ovmf/
>            ln -s --force ${ovmfpackage}/FV/OVMF_VARS.fd /run/${dirName}/nix-ovmf/
>          '')}
> +
> +        ${if cfg.qemu.hook != null then ''
> +          # copy qemu hook script
> +          mkdir -p /var/lib/libvirt/hooks
> +          chmod 755 /var/lib/libvirt/hooks

```suggestion
          mkdir -p -m 755 /var/lib/libvirt/hooks
```
