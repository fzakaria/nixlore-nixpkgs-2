From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager: Can't use UEFI in QEMU
Date: Fri, 12 Mar 2021 16:13:52 +0000
Message-ID: <115996.c797592426@nixpkgs.nixlore.dev>
In-Reply-To: <115996@nixpkgs.nixlore.dev>
References: <115996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-797592426
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me:
```
virtualisation.libvirtd = {
  allowedBridges = [
    "nm-bridge"
    "virbr0"
  ];
  enable = true;
  qemuRunAsRoot = false;
};
```
`~/.config/libvirt/qemu.conf`:
`nvram = ["/run/libvirt/nix-ovmf/OVMF_CODE.fd:/run/libvirt/nix-ovmf/OVMF_VARS.fd"]`
