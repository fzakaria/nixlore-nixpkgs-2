From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Sun, 17 Jul 2022 12:13:42 +0000
Message-ID: <180222.rc922824039@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc915126296@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc915126296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r922824039
X-GitHub-Login: YorikSar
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

Yes, it is. I don't know if this is the correct line though. I really don't know whether this is used anywhere because my feeling is that this mapping is used only for running NixOS VMs on some hosts... Git blame shows that it was added by @matthewbauer in https://github.com/NixOS/nixpkgs/commit/753c63dbc11bbd8a090a953acb8f9669f7f0ecf0, with no trace of PR.
