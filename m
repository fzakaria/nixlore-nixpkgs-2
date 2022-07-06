From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Wed, 06 Jul 2022 18:12:28 +0000
Message-ID: <180222.rc915126296@nixpkgs.nixlore.dev>
In-Reply-To: <180222.patch.e0fd1313108b@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.patch.e0fd1313108b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r915126296
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
> @@ -4,29 +4,41 @@
> [...]
> +  qemuBinary = qemuPkg: (
> +    if qemuPkg.stdenv.isLinux then {
> +      x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu max";
> +      armv7l-linux = "${qemuPkg}/bin/qemu-system-arm -machine virt,accel=kvm:tcg -cpu max";
> +      aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=max,accel=kvm:tcg -cpu max";
> +      powerpc64le-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
> +      powerpc64-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
> +      x86_64-darwin = "${qemuPkg}/bin/qemu-kvm -cpu max";

I don't fully get this. Is this the command for emulating a `x86_64-darwin` machine for any Linux qemu? Maybe that could be added as an explanation above, the `isLinux` followed by this `darwin` here is confusing
