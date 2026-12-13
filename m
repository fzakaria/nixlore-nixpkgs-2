From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x86_energy_perf_policy: move to top-level, use linux_latest source
Date: Sun, 13 Dec 2026 12:43:09 +0000
Message-ID: <601834.patch.4f200c95a519@nixpkgs.nixlore.dev>
In-Reply-To: <601834@nixpkgs.nixlore.dev>
References: <601834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601834/commits/4f200c95a519659620b8e6603052746fe931df9e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x8/x86_energy_perf_policy/package.nix     | 36 +++++++++++++++++++
 .../linux/x86_energy_perf_policy/default.nix  | 34 ------------------
 pkgs/top-level/all-packages.nix               |  4 +--
 pkgs/top-level/linux-kernels.nix              |  3 +-
 4 files changed, 38 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/x8/x86_energy_perf_policy/package.nix
 delete mode 100644 pkgs/os-specific/linux/x86_energy_perf_policy/default.nix

diff --git a/pkgs/by-name/x8/x86_energy_perf_policy/package.nix b/pkgs/by-name/x8/x86_energy_perf_policy/package.nix
new file mode 100644
index 000000000000..926662517da2
--- /dev/null
+++ b/pkgs/by-name/x8/x86_energy_perf_policy/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  linux_latest,
+}:
+
+stdenv.mkDerivation {
+  pname = "x86_energy_perf_policy";
+
+  inherit (linux_latest) src version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    cd tools/power/x86/x86_energy_perf_policy
+    sed -i 's,/usr,,g' Makefile
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin $out/share/man/man8
+  '';
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  meta = {
+    description = "Set the energy versus performance policy preference bias on recent X86 processors";
+    mainProgram = "x86_energy_perf_policy";
+    homepage = "https://www.kernel.org/";
+    license = lib.licenses.gpl2Only;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ]; # x86-specific
+  };
+}
diff --git a/pkgs/os-specific/linux/x86_energy_perf_policy/default.nix b/pkgs/os-specific/linux/x86_energy_perf_policy/default.nix
deleted file mode 100644
index 7d850fac60d6..000000000000
--- a/pkgs/os-specific/linux/x86_energy_perf_policy/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  kernel,
-}:
-
-stdenv.mkDerivation {
-  pname = "x86_energy_perf_policy";
-  version = kernel.version;
-
-  src = kernel.src;
-
-  postPatch = ''
-    cd tools/power/x86/x86_energy_perf_policy
-    sed -i 's,/usr,,g' Makefile
-  '';
-
-  preInstall = ''
-    mkdir -p $out/bin $out/share/man/man8
-  '';
-
-  makeFlags = [ "DESTDIR=$(out)" ];
-
-  meta = {
-    description = "Set the energy versus performance policy preference bias on recent X86 processors";
-    mainProgram = "x86_energy_perf_policy";
-    homepage = "https://www.kernel.org/";
-    license = lib.licenses.gpl2Only;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ]; # x86-specific
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8e944071d37..37f74ef6c98e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8439,9 +8439,7 @@ with pkgs;
     timeshift-minimal
     ;
 
-  tlp = callPackage ../tools/misc/tlp {
-    inherit (linuxPackages) x86_energy_perf_policy;
-  };
+  tlp = callPackage ../tools/misc/tlp { };
 
   trustedqsl = tqsl; # Alias added 2019-02-10
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 181565da1034..447a32805225 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -539,8 +539,6 @@ in
 
         vmware = callPackage ../os-specific/linux/vmware { };
 
-        x86_energy_perf_policy = callPackage ../os-specific/linux/x86_energy_perf_policy { };
-
         xone =
           if lib.versionAtLeast kernel.version "5.4" then callPackage ../os-specific/linux/xone { } else null;
 
@@ -602,6 +600,7 @@ in
         rtl8723bs = throw "rtl8723bs was added in mainline kernel version 4.12"; # Added 2023-06-14
         rtl8821ce = throw "rtl8821ce has been removed due to lack of maintenance"; # Added 2026-07-22
         vm-tools = self.mm-tools;
+        x86_energy_perf_policy = lib.warnOnInstantiate "x86_energy_perf_policy has been moved to toplevel." pkgs.x86_energy_perf_policy; # added 2026-12-13
         xmm7360-pci = throw "Support for the XMM7360 WWAN card was added to the iosm kmod in mainline kernel version 5.18";
         amdgpu-pro = throw "amdgpu-pro was removed due to lack of maintenance"; # Added 2024-06-16
         kvdo = throw "kvdo was removed, because it was added to mainline in kernel version 6.9"; # Added 2024-07-08
