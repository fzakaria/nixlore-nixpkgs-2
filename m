From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] Add acpi_call module
Date: Sat, 20 Jun 2020 11:11:28 +0000
Message-ID: <91160.patch.cbdcc55f37ad@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/cbdcc55f37ad1df7503896492ff8c0a0e529d16e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/acpi_call.nix    | 10 ++++++++++
 lenovo/thinkpad/x230/default.nix |  5 +----
 2 files changed, 11 insertions(+), 4 deletions(-)
 create mode 100644 lenovo/thinkpad/acpi_call.nix

diff --git a/lenovo/thinkpad/acpi_call.nix b/lenovo/thinkpad/acpi_call.nix
new file mode 100644
index 000000000000..f8c17dcc4901
--- /dev/null
+++ b/lenovo/thinkpad/acpi_call.nix
@@ -0,0 +1,10 @@
+# acpi_call makes tlp work for newer thinkpads
+
+{ config, ... }:
+
+{
+  boot = {
+    kernelModules = [ "acpi_call" ];
+    extraModulePackages = with config.boot.kernelPackages; [ acpi_call ];
+  };
+}
diff --git a/lenovo/thinkpad/x230/default.nix b/lenovo/thinkpad/x230/default.nix
index 604df3d166d3..32e5c13c7da6 100644
--- a/lenovo/thinkpad/x230/default.nix
+++ b/lenovo/thinkpad/x230/default.nix
@@ -4,14 +4,11 @@
   imports = [
     ../.
     ../../../common/cpu/intel
+    ../acpi_call.nix
   ];
 
   boot = {
-    extraModulePackages = with config.boot.kernelPackages; [
-      acpi_call
-    ];
     kernelModules = [
-      "acpi_call"
       "tpm-rng"
     ];
   };
