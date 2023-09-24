From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-input-config: init at 1.3.3
Date: Sun, 24 Sep 2023 06:02:18 +0000
Message-ID: <257021.patch.8fe73fff064e@nixpkgs.nixlore.dev>
In-Reply-To: <257021@nixpkgs.nixlore.dev>
References: <257021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257021/commits/8fe73fff064ed8332c681373d28cd5f3bf6baab5
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-input-config/package.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sw/sway-input-config/package.nix

diff --git a/pkgs/by-name/sw/sway-input-config/package.nix b/pkgs/by-name/sw/sway-input-config/package.nix
new file mode 100644
index 000000000000..5a5f4da3a627
--- /dev/null
+++ b/pkgs/by-name/sw/sway-input-config/package.nix
@@ -0,0 +1,36 @@
+{ python3Packages
+, lib
+, qt5
+, fetchFromGitHub
+,
+}:
+let
+  version = "1.3.3";
+in
+python3Packages.buildPythonApplication {
+  pname = "sway-input-config";
+  inherit version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Sunderland93";
+    repo = "sway-input-config";
+    rev = "v${version}";
+    hash = "sha256-sZHjx5bmwZIoTDnEJ1/pfdqawk4JUJKA4Zhj2hoXeaQ=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ i3ipc pyside2 ];
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  postFixup = ''
+    wrapQtApp $out/bin/sway-input-config --prefix QT_PLUGIN_PATH : ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}
+  '';
+
+  meta = with lib; {
+    description = "Input device configurator for Sway";
+    homepage = "https://github.com/Sunderland93/sway-input-config";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ mightyiam ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e08ae8d19e2..a3e5c65a404a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35564,6 +35564,8 @@ with pkgs;
 
   styx = callPackage ../applications/misc/styx { };
 
+  sway-input-config = callPackage ../by-name/sw/sway-input-config/package.nix { };
+
   sway-launcher-desktop = callPackage ../applications/misc/sway-launcher-desktop { };
 
   tart = callPackage ../applications/virtualization/tart { };
