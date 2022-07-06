From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Wed, 06 Jul 2022 18:14:15 +0000
Message-ID: <180222.rc915127669@nixpkgs.nixlore.dev>
In-Reply-To: <180222.patch.e0fd1313108b@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.patch.e0fd1313108b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r915127669
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
> @@ -4,29 +4,41 @@
> [...]
> +      powerpc64-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
> +      x86_64-darwin = "${qemuPkg}/bin/qemu-kvm -cpu max";
> +    } else if qemuPkg.stdenv.isDarwin then
> +      (
> +        if qemuPkg.stdenv.isAarch64 then {
> +          aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=2,accel=hvf:tcg -cpu max";
> +        } else if qemuPkg.stdenv.isx86_64 then {
> +          x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine type=q35,accel=hvf:tcg -cpu max";

And I guess this is the other way around then, emulating `x86_64-linux` from any x86_64 darwin.

The fact that this has to be declared this way leads me to believe this is expressed in a rather poor way. What about emulating other systems from darwin? Where do the command line arguments come from? Could we set up a matrix instead of nested if conditions?
