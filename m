From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Wed, 26 Apr 2023 21:04:56 +0000
Message-ID: <228355.c1524044683@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1524044683
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the moment I see that with `writableStore` set, the nix store ends up as a $TMPDIR/store.img file which is discarded each time the guest is booted so that changes are lost.

This is strange. `writableStoreUseTmpfs` should have prevented that. Did you delete local `nixos.qcow2` image before you tried running with this flag? It sometimes persists things that prevent major changes in VM configuration.

As for the title issue, I didn't try this configuration with attached drives. I  would guess there is some assumption in `qemu-vm` module that first drive is treated specially or something like that.
