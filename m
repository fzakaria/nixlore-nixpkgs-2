From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.gnome-system-monitor: Fix privileged operations
Date: Tue, 09 Aug 2022 10:21:19 +0000
Message-ID: <185765.patch.72ce311da0c6@nixpkgs.nixlore.dev>
In-Reply-To: <185765@nixpkgs.nixlore.dev>
References: <185765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185765/commits/72ce311da0c618ed95719c909c70b8cc393d7b5f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was checking /usr/bin/pkexec, which is not available on NixOS. Instead, we need to look for the setuid wrapper in /run/wrappers/bin/pkexec.
---
 .../gnome/core/gnome-system-monitor/default.nix     |  5 +++++
 .../gnome/core/gnome-system-monitor/fix-paths.patch | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch

diff --git a/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix b/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
index 5d24a23e4118..aad4744935be 100644
--- a/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
     sha256 = "EyOdIgMiAaIr0pgzxXW2hIFnANLeFooVMCI1d8XAddw=";
   };
 
+  patches = [
+    # Fix pkexec detection on NixOS.
+    ./fix-paths.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
diff --git a/pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch b/pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch
new file mode 100644
index 000000000000..ab6e845ae4bf
--- /dev/null
+++ b/pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/src/gsm_pkexec.cpp b/src/gsm_pkexec.cpp
+index 868969ba..51eb93b5 100644
+--- a/src/gsm_pkexec.cpp
++++ b/src/gsm_pkexec.cpp
+@@ -33,6 +33,7 @@ gboolean gsm_pkexec_create_root_password_dialog(const char *command)
+ gboolean
+ procman_has_pkexec(void)
+ {
+-    return g_file_test("/usr/bin/pkexec", G_FILE_TEST_EXISTS);
++    return g_file_test("/run/wrappers/bin/pkexec", G_FILE_TEST_EXISTS)
++        || g_file_test("/usr/bin/pkexec", G_FILE_TEST_EXISTS);
+ }
+ 
