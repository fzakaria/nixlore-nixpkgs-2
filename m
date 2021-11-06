From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Sat, 06 Nov 2021 14:55:37 +0000
Message-ID: <125948.c962463269@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-962463269
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the slow path of using QEMU without KVM when `/dev/kvm` is not read-/writable is generally broken right now.

On my machine QEMU now gets stuck at
```
# Booting from ROM...
# Probing EDD (edd=off to disable)... ok
```
This was working fine yesterday but I can't reproduce what changed.
Everything's also working fine when KVM is available.

The following change fixes it.

```diff
diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
index 84f9060acd6..ebcdd61f587 100644
--- a/nixos/lib/qemu-common.nix
+++ b/nixos/lib/qemu-common.nix
@@ -22,7 +22,7 @@ rec {
         else throw "Unknown QEMU serial device for system '${pkgs.stdenv.hostPlatform.system}'";
 
   qemuBinary = qemuPkg: {
-    x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu max";
+    x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu qemu64";
     armv7l-linux = "${qemuPkg}/bin/qemu-system-arm -enable-kvm -machine virt -cpu host";
     aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -enable-kvm -machine virt,gic-version=host -cpu host";
     powerpc64le-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
```
It's similar to what's reported in https://github.com/NixOS/nixpkgs/issues/141596#issue-1025938610
