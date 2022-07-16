From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Sat, 16 Jul 2022 19:48:53 +0000
Message-ID: <164064.c1186276878@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1186276878
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, below is a summary of my issues:

1) `ovmffull` on `nixpkgs/cab0dd3777d0e98ff37fd804fa6f8797331c85fd`: win11 VMs with Nvidia GPU under VFIO and, obviously, with TPM, work.
2) `ovmffull` after `nixpkgs/cab0dd3777d0e98ff37fd804fa6f8797331c85fd`: win11 VMs with Nvidia GPU under VFIO hang immediately on start, before GPU is initialized. If I add virtual video (QXL), my VFIO GPU gets initialized and the VM hangs after displaying TianoCore logo. If I use ramfb, VM hangs without displaying anything.
3) Same applies to https://github.com/NixOS/nixpkgs/pull/181498
4) TPM indeed works well (win11 boots) for https://github.com/NixOS/nixpkgs/pull/181498
5) TPM works well (win11 boots) for on `nixpkgs/nixos-unstable`. This is expected, I believe win11 does not use TPM 1.0.
6) The VFIO hang manifests despite presence/absence of `shmem` devices (for looking glass).
7) The VFIO hang manifests despite presence/absence of TPM devices.

So, the actual problem is not related to TPM, the actual problem is that VFIO is somehow broken in new ed2k, but for some reason it only manifests in full OVMF builds.
