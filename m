From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] apple/macbook-air/4: enable RC6p, RC6pp GPU sleep states
Date: Sat, 20 Jun 2020 11:11:06 +0000
Message-ID: <91160.patch.19c0c04f6149@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/19c0c04f614945bed1bca0e2eba8e7faaa6c7d0e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 apple/macbook-air/4/default.nix           | 5 ++++-
 common/cpu/intel/sandy-bridge/default.nix | 9 +++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 common/cpu/intel/sandy-bridge/default.nix

diff --git a/apple/macbook-air/4/default.nix b/apple/macbook-air/4/default.nix
index 146289de41e1..181a099799a1 100644
--- a/apple/macbook-air/4/default.nix
+++ b/apple/macbook-air/4/default.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 
 {
-  imports = [ ../. ];
+  imports = [
+    ../.
+    ../../../common/cpu/intel/sandy-bridge
+  ];
 
   boot.kernelParams = [
     "acpi_backlight=vendor"
diff --git a/common/cpu/intel/sandy-bridge/default.nix b/common/cpu/intel/sandy-bridge/default.nix
new file mode 100644
index 000000000000..682815cee473
--- /dev/null
+++ b/common/cpu/intel/sandy-bridge/default.nix
@@ -0,0 +1,9 @@
+{
+  imports = [ ../. ];
+
+  # Enables RC6, RC6p and RC6pp.
+  # Last two are only available on Sandy Bridge CPUs (circa 2011).
+  boot.kernelParams = [
+    "i915.enable_rc6=7"
+  ];
+}
