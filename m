From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove usePredictableInterfaceNames=false from qemu-vm.nix
Date: Sat, 14 Oct 2023 13:31:29 +0000
Message-ID: <259012.c1762906394@nixpkgs.nixlore.dev>
In-Reply-To: <259012@nixpkgs.nixlore.dev>
References: <259012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259012#issuecomment-1762906394
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The vm should use predictable names. For the first virtio interface this seems to be ens3.

It's actually the contrary.
<rant>
Unlike what the name implies, the naming scheme used by systemd is deterministic ([mostly](https://serverfault.com/questions/1054764/systemds-predictable-interface-names-not-being-predictable)), but it's not predictable at all.
Say that I define a virtual interface, during the boot systemd will rename it in a way that depends on either the PCI topology or MAC address used by QEMU, neither of which I can control or should I even care about. So, the only way to configure it declaratively from NixOS is to boot the VM once, copy down the name, update the configuration and rebuild.
You also have to hope the name won't change after an update of QEMU.
</rant>

If for some reason you want these names, you can use `lib.mkVMOverride true` to override the value in qemu-vm.nix.
