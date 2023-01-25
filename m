From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: symlink AAVMF.fd and OVMF.fd
Date: Wed, 25 Jan 2023 16:07:09 +0000
Message-ID: <212571.c1403854189@nixpkgs.nixlore.dev>
In-Reply-To: <212571@nixpkgs.nixlore.dev>
References: <212571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212571#issuecomment-1403854189
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All I have is:

I mean, I have the following tags in my libvirt VM XML config to make VM use UEFI:
```
  <os>
    <type arch="x86_64" machine="pc-q35-7.0">hvm</type>
    <loader type="rom">/nix/store/ccvy9lf59x453kcs906l8g9didbxssxc-qemu-ovmf/FV/OVMF.fd</loader>
    <boot dev="hd"/>
    <bootmenu enable="no"/>
  </os>
```
If I use OVMF_CODE.fd or OVMF_VARS.fd instead, the VM doesn't boot
