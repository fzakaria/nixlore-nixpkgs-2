From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: symlink AAVMF.fd and OVMF.fd
Date: Fri, 27 Jan 2023 23:58:42 +0000
Message-ID: <212571.c1407201711@nixpkgs.nixlore.dev>
In-Reply-To: <212571@nixpkgs.nixlore.dev>
References: <212571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212571#issuecomment-1407201711
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am not an uefi & vm expert, but my windows kvm boots fine with the following as loader
````
  <os>
    <type arch="x86_64" machine="pc-q35-6.1">hvm</type>
    <loader readonly="yes" type="pflash">/run/libvirt/nix-ovmf/OVMF_CODE.fd</loader>
    <nvram>/var/lib/libvirt/qemu/nvram/Windows_VARS.fd</nvram>
    <boot dev="hd"/>
  </os>
````

possibly it helps with your issue.
If i remember right it asked me for the nvram value on creation, and thats basically just a place where it wants to store the uefi variables from the vm, but possibly thats not needed if the bootmenu is disabled.
What i see as difference, that the loader type differs.
