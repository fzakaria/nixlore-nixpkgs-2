From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Sun, 17 Jul 2022 12:20:21 +0000
Message-ID: <180222.rc922824954@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc915127669@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc915127669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r922824954
X-GitHub-Login: YorikSar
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

> What about emulating other systems from darwin?

It is possible, but requires investigation. Also main focus here is on providing native virtualisation without emulation (`tcg` is enabled only for consistency here).

> Where do the command line arguments come from?

Mainly Internet research, trial and error. The `q35` was suggested by @willcohen in https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150188226. Do you think we should document everything that happens in these parameters?

> Could we set up a matrix instead of nested if conditions?

It's quite straightforward for Darwin part, because it doesn't support many combinations. For Linux part though it would make the number of elements in this list square of the current number. I've tried making it easier to read.
