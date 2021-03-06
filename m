From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-flags: add ppc64
Date: Sat, 06 Mar 2021 08:37:31 +0000
Message-ID: <115175.rc588854043@nixpkgs.nixlore.dev>
In-Reply-To: <115175.rc588853364@nixpkgs.nixlore.dev>
References: <115175@nixpkgs.nixlore.dev> <115175.rc588853364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115175#discussion_r588854043
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/qemu-flags.nix b/nixos/lib/qemu-flags.nix
> @@ -18,13 +18,15 @@ rec {
> [...]
> +        else if (with pkgs.stdenv.hostPlatform; isAarch32 || isAarch64 || isPower) then "ttyAMA0"
>          else throw "Unknown QEMU serial device for system '${pkgs.stdenv.hostPlatform.system}'";
>  
>    qemuBinary = qemuPkg: {
>      x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu max";
>      armv7l-linux = "${qemuPkg}/bin/qemu-system-arm -enable-kvm -machine virt -cpu host";
>      aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -enable-kvm -machine virt,gic-version=host -cpu host";
> +    powerpc64le-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";

Yeah. I thought a little about that - for this to be fully general, I think we'd need a third "vmhost" platform (which may not be the same as the "vmguest" = hostPlatform) and this would have to be a vmhost x vmguest matrix. For now I assume this will only be used for cross.
