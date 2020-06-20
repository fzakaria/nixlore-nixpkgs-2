From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] Add basic support for 6th-gen X1
Date: Sat, 20 Jun 2020 11:11:20 +0000
Message-ID: <91160.patch.d0a8097eec8c@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/d0a8097eec8cabbcd50fcff20548d7882feb7d8b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/x1/6th-gen/QHD/default.nix | 9 +++++++++
 lenovo/thinkpad/x1/6th-gen/default.nix     | 5 +++++
 lenovo/thinkpad/x1/default.nix             | 6 ++++++
 3 files changed, 20 insertions(+)
 create mode 100644 lenovo/thinkpad/x1/6th-gen/QHD/default.nix
 create mode 100644 lenovo/thinkpad/x1/6th-gen/default.nix
 create mode 100644 lenovo/thinkpad/x1/default.nix

diff --git a/lenovo/thinkpad/x1/6th-gen/QHD/default.nix b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
new file mode 100644
index 000000000000..55438fd7e4d4
--- /dev/null
+++ b/lenovo/thinkpad/x1/6th-gen/QHD/default.nix
@@ -0,0 +1,9 @@
+# X1 6th generation with a QHD (2560x1440px) display
+{
+  imports = [
+    ../.
+  ];
+
+  services.xserver.dpi = 210;
+  fonts.fontconfig.dpi = 210;
+}
diff --git a/lenovo/thinkpad/x1/6th-gen/default.nix b/lenovo/thinkpad/x1/6th-gen/default.nix
new file mode 100644
index 000000000000..665d3d41b750
--- /dev/null
+++ b/lenovo/thinkpad/x1/6th-gen/default.nix
@@ -0,0 +1,5 @@
+{
+  imports = [
+    ../.
+  ];
+}
diff --git a/lenovo/thinkpad/x1/default.nix b/lenovo/thinkpad/x1/default.nix
new file mode 100644
index 000000000000..870d9a857742
--- /dev/null
+++ b/lenovo/thinkpad/x1/default.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ../.
+    ../../../common/cpu/intel
+  ];
+}
