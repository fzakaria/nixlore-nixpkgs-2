From: "fl42v" <fl42v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualising AArch64 with UEFI - virt-manager complains about insufficient block storage
Date: Tue, 19 Dec 2023 12:39:14 +0000
Message-ID: <175202.c1862686319@nixpkgs.nixlore.dev>
In-Reply-To: <175202@nixpkgs.nixlore.dev>
References: <175202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175202#issuecomment-1862686319
X-GitHub-Login: fl42v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anyone else has the same problem, make sure to have

```Nix
virtualisation.libvirtd.qemu.ovmf.packages = [
  pkgs.pkgsCross.aarch64-multiplatform.OVMF.fd # AAVMF
  pkgs.OVMF.fd
];
```

and not just ovmf.fd. The broken symlink for aavmf will probably still be there, but virt-manager won't complain about missing efi binaries and use the correct store path instead. Hope it helps :)
