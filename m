From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: make it possible to boot a UEFI aarch64 vm on x86_64
Date: Sat, 21 May 2022 12:40:34 +0000
Message-ID: <173110.rc878691164@nixpkgs.nixlore.dev>
In-Reply-To: <173110.rc877779905@nixpkgs.nixlore.dev>
References: <173110@nixpkgs.nixlore.dev> <173110.rc877779905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173110#discussion_r878691164
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -141,9 +147,9 @@ in
>      (mkRenamedOptionModule
>        [ "virtualisation" "libvirtd" "qemuOvmf" ]
>        [ "virtualisation" "libvirtd" "qemu" "ovmf" "enable" ])
> -    (mkRenamedOptionModule
> +    (mkRemovedOptionModule
>        [ "virtualisation" "libvirtd" "qemuOvmfPackage" ]
> -      [ "virtualisation" "libvirtd" "qemu" "ovmf" "package" ])
> +      "If this option was set to `foo`, set the option `virtualisation.libvirtd.qemu.ovmf.packages' to `[foo.fd]` instead.")

I don't know what you find unclear, so maybe you can suggest a formulation that would be clearer to you?

The point is that if before you had `virtualisation.libvirtd.qemuOvmfPackage = foo` you should replace that by `virtualisation.libvirtd.qemu.ovmf.packages = [ foo.fd ]`.
