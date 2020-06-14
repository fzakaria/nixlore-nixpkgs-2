From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sun, 14 Jun 2020 20:14:15 +0000
Message-ID: <90280.rc439863686@nixpkgs.nixlore.dev>
In-Reply-To: <90280.patch.37bb17cdd498@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.patch.37bb17cdd498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r439863686
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -38,14 +38,13 @@ edk2.mkDerivation projectDscPath {
> [...]
> -    dd of=$fd/AAVMF/QEMU_EFI-pflash.raw       if=/dev/zero bs=1M    count=64
> -    dd of=$fd/AAVMF/QEMU_EFI-pflash.raw       if=$fd/FV/QEMU_EFI.fd conv=notrunc
> -    dd of=$fd/AAVMF/vars-template-pflash.raw if=/dev/zero bs=1M    count=64
> +    # Use Debian dir layout: https://salsa.debian.org/qemu-team/edk2/blob/debian/debian/rules
> +    # Note that Fedora dir layout is different: https://src.fedoraproject.org/cgit/rpms/edk2.git/tree/edk2.spec
> +    dd of=$fd/FV/AAVMF_CODE.fd  if=/dev/zero bs=1M    count=64
> +    dd of=$fd/FV/AAVMF_CODE.fd  if=$fd/FV/QEMU_EFI.fd conv=notrunc
> +    dd of=$fd/FV/AAVMF_VARS.fd  if=/dev/zero bs=1M    count=64

I wonder if this can end up breaking some current uses.

Maybe we want to provide symlinks to the fedora dir layout?
