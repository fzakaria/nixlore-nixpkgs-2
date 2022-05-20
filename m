From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: make it possible to boot a UEFI aarch64 vm on x86_64
Date: Fri, 20 May 2022 06:30:42 +0000
Message-ID: <173110.rc877779905@nixpkgs.nixlore.dev>
In-Reply-To: <173110.patch.110c6e6c966b@nixpkgs.nixlore.dev>
References: <173110@nixpkgs.nixlore.dev> <173110.patch.110c6e6c966b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173110#discussion_r877779905
X-GitHub-Login: Mindavi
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

Not sure about this change. Could you clarify?
