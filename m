From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Wed, 01 Sep 2021 10:59:02 +0000
Message-ID: <121903.c910170199@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-910170199
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Folks,

In case it helps you find a way forward here, following these and other instructions that I found online, I managed to piece together how to use @thefloweringash's unreleased sigtool `entitlements` branch to add the required `hypervisor` entitlement as part of (in my case, a nix flake-based) packaging of qemu 6.1.0.

Patches are at https://github.com/mstone/qemu-m1 if you want to take a look, though they can certainly be cleaned up further -- apologies in advance.

Like @mroi, I also disable qemu's meson-based `codesign` scripting since nixpkgs has gone with `sigtool`-based code signing instead, although here since I've already made a separate repo for applying Alex Graf's patches, I just chose to tack one more patch on to this end instead of handling things at the nix level.
