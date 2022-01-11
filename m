From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd-image-riscv64: Add an -installer variant like others
Date: Tue, 11 Jan 2022 01:31:30 +0000
Message-ID: <154372.patch.ccd4dc3b98a1@nixpkgs.nixlore.dev>
In-Reply-To: <154372@nixpkgs.nixlore.dev>
References: <154372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154372/commits/ccd4dc3b98a175fac2b19343ba91aa41750b8311
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sd-card/sd-image-riscv64-qemu-installer.nix        | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer.nix

diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer.nix
new file mode 100644
index 000000000000..90c1b8413adc
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu-installer.nix
@@ -0,0 +1,10 @@
+{
+  imports = [
+    ../../profiles/installation-device.nix
+    ./sd-image-riscv64-qemu.nix
+  ];
+
+  # the installation media is also the installation target,
+  # so we don't want to provide the installation configuration.nix.
+  installer.cloneConfig = false;
+}
