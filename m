From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Thu, 27 Apr 2023 11:38:55 +0000
Message-ID: <228355.c1525540845@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1525540845
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar 

> This is strange. `writableStoreUseTmpfs` should have prevented that. Did you delete local `nixos.qcow2` image before you tried running with this flag? It sometimes persists things that prevent major changes in VM configuration.

https://github.com/NixOS/nixpkgs/blob/63b758df7bec553f89a2578f7b85e8d3da02ea50/nixos/modules/virtualisation/qemu-vm.nix#L144-L148

This line runs on every start of the VM if you have a writable store (not on tmpfs), replacing the store with a fresh CoW copy of the original store.

Re @RaitoBezarius

> Could I get you to test your code on NixOS 22.11 ? Then, we can slowly figure out what's the root cause.

21.11 @ 60c0f762658916a4a5b5a36b3e06486f8301daf4 (retrieved just now) is also broken in the same way.

> I surmise a Nix store confusion at mount time. 

Yeah, that seems consistent with my experience. Dropping into a shell with `QEMU_KERNEL_PARAMS='loglevel=10 boot.debug1mounts systemd.debug-shell=1 '` I'm finding it quite difficult to spot anything wrong. The nix store is available via the host under `/mnt-root/nix/store`, and at least some of the files that are being complained about are available, e.g. `/mnt-root/nix/store/vs51yw4s7xmsqxivap64ry2yfzjhdxji-systemd-253.2/lib/systemd/system-generators/systemd-integritysetup-generator` exists.

> Could you clarify you are running a macOS machine with Nix and you want an aarch64-linux NixOS VM with QEMU right?

Yes. It's a macOS darwin-aarch64, and I want to run a linux-aarch64 VM under qemu.

The background behind what I'm trying to do: One thing is that nix on the host is very slow with a possible IO/filesystem bottleneck among other things (antivirus I don't have control over?). Within the VM everything is blazing fast. I want to build a VM on the host once and then work more or less within the VM only. My motivation for building the VM on the host is to have a good bootstrapping recipe (via `nixpkgs#darwin.builder`) I can share with others.

> Apologies I don't have a lot of experience with macOS, so please bear with me as I understand the whole picture.

No worries, neither do I! :) I also regret not being able to test some other configurations (darwin-x86) myself, since I want to build recipes I can share with others with a good expectation it will work regardless of their configuration.
