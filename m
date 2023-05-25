From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.mountHostNixStore` option
Date: Thu, 25 May 2023 15:30:12 +0000
Message-ID: <227881.c1563108699@nixpkgs.nixlore.dev>
In-Reply-To: <227881@nixpkgs.nixlore.dev>
References: <227881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227881#issuecomment-1563108699
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent all the day working on that. The whole problem is that we had very weird semantics on how we did our LUKS testing.

Instead of booting on the real rootfs, we just had a "bootfs" which was used for preparating a LUKS rootfs.

This way, what we do is booting on bootfs, formatting our LUKS rootfs, use `bootctl` to select a specialization that boots on the LUKS rootfs and hop.

The problem here is that a large implicit assumption is done here: when booting the LUKS rootfs, we assume we have a proper Nix store to "boot" into our system closure even if the LUKS rootfs is… empty (of 512MiB).

It's not written anywhere and it is like some ad-hoc practice to do this kind of testing.

I think this is misleading test, what should be tested is booting a NixOS system in a **LUKS rootfs**, not a frankenstein of NixOS system in host Nix store and empty LUKS rootfs via specialization.

Therefore, I set to find a solution on how to get our framework to enable testing LUKS rootfs, which is annoyingly hard because `make-disk-image` is made for `fsType` which are supported by `mkfs.${fsType}` basically.

And even if I hacked a support for LUKS there (which does not really make sense), parameters would will expose an impedence mismatch.

So really, the end solution here is to provide custom partitioning scripts via disko or any structured tooling similar, but that's not realistic for the time being.

Other options include:

- doing a bootfs + having a nix store image or a host nix store: make-disk-image it and go with it. → I am not in favor of this solution because we should not be testing with /dev/vda and /dev/vdb, but really with **one disk** tying everything together.
- mounting the host nix store even with the bootloader: waste of the "inside nix store image", we could also not generate it, see the `noNixStore` draft PR. #227883 — this indeed fixes the issue because I can reboot on the "empty" LUKS root via my host Nix store. → okay grade solution but probably not "long term" and "proper"
- at make-disk-image time: generate a side-effect to re-encrypt the target disk in LUKS via a `postDeviceCommands` or something similar. → that's a not that bad solution, it's just not obvious how to wire up the side-effect and control it nicely.
- use `systemd-repart` to create the good images → that's the optimal solution IMHO here, but @nikstur is the domain expert on this for now and I'm not so sure how to integrate it. It seems it cannot do re-encryption also unfortunately which would have been sweet.

I'm looking into the 2 last solutions at the moment, if you have any preference or input @alyssais let me know.
