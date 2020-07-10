From: "Marco Orovecchia" <marco@orovecchia.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-blocks: init at 2020-07-09
Date: Fri, 10 Jul 2020 16:46:59 +0000
Message-ID: <92858.patch.039abdc6fe49@nixpkgs.nixlore.dev>
In-Reply-To: <92858@nixpkgs.nixlore.dev>
References: <92858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92858/commits/039abdc6fe49bec8a8ad86021da788af5d20afe4
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Patch-plugindir-to-output.patch      | 13 ++++++++
 .../applications/misc/rofi-blocks/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch
 create mode 100644 pkgs/applications/misc/rofi-blocks/default.nix

diff --git a/pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch b/pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch
new file mode 100644
index 000000000000..6238deba16a3
--- /dev/null
+++ b/pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 1ca2cc6..078001b 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -57,7 +57,7 @@ PKG_CHECK_MODULES([glib],     [glib-2.0 >= 2.40 gio-unix-2.0 gmodule-2.0 json-gl
+ PKG_CHECK_MODULES([cairo],    [cairo])
+ PKG_CHECK_MODULES([rofi],     [rofi])
+ 
+-[rofi_PLUGIN_INSTALL_DIR]="`$PKG_CONFIG --variable=pluginsdir rofi`"
++[rofi_PLUGIN_INSTALL_DIR]="`echo $out/lib/rofi`"
+ AC_SUBST([rofi_PLUGIN_INSTALL_DIR])
+ 
+ LT_INIT([disable-static])
diff --git a/pkgs/applications/misc/rofi-blocks/default.nix b/pkgs/applications/misc/rofi-blocks/default.nix
new file mode 100644
index 000000000000..6fc8846ec6ab
--- /dev/null
+++ b/pkgs/applications/misc/rofi-blocks/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, rofi-unwrapped, pkg-config, autoreconfHook, json-glib, cairo }:
+
+stdenv.mkDerivation rec {
+  pname = "rofi-blocks";
+  version = "2020-07-09";
+
+  src = fetchFromGitHub {
+    owner = "OmarCastro";
+    repo = pname;
+    rev = "f219ceedd1c7baab6de92a69e94ee68bcad8f2bc";
+    sha256 = "1mn2dq30zm7ilsyjcxbbr3l999zisdyfg5z6k7j5z9wa8zbcss0l";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook json-glib cairo ];
+
+  buildInputs = [ rofi-unwrapped ];
+
+  enableParallelBuilding = true;
+
+  patches = [
+    ./0001-Patch-plugindir-to-output.patch
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Rofi modi that allows controlling rofi content throug communication with an external program.";
+    homepage = "https://github.com/OmarCastro/rofi-blocks";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ oro ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f75b3a41a2e6..5fd26e562a1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22138,6 +22138,8 @@ in
 
   rofi-systemd = callPackage ../tools/system/rofi-systemd { };
 
+  rofi-blocks = callPackage ../applications/misc/rofi-blocks { };
+
   rootlesskit = callPackage ../tools/virtualization/rootlesskit {};
 
   rpcs3 = libsForQt5.callPackage ../misc/emulators/rpcs3 { };
