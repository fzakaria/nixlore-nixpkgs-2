From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6Packages.qt-jdenticon: init at 0.3.0
Date: Sun, 12 Dec 2021 23:13:27 +0000
Message-ID: <150487.patch.14672b9fd1b0@nixpkgs.nixlore.dev>
In-Reply-To: <150487@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487/commits/14672b9fd1b0f8e68c94d9700f4f91f3421b5c52
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-jdenticon/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-jdenticon/default.nix

diff --git a/pkgs/development/libraries/qt-jdenticon/default.nix b/pkgs/development/libraries/qt-jdenticon/default.nix
new file mode 100644
index 000000000000..1eec74a154ff
--- /dev/null
+++ b/pkgs/development/libraries/qt-jdenticon/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qmake,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qt-jdenticon";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Nheko-Reborn";
+    repo = "qt-jdenticon";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Q5M7+XkY+/IS45rcFLYPfbcvQm8LDk4S9gzKigCIM7s=";
+  };
+
+  nativeBuildInputs = [ qmake ];
+  buildInputs = [ qtbase ];
+
+  dontWrapQtApps = true;
+
+  postPatch = ''
+    # Fix plugins dir
+    substituteInPlace QtIdenticon.pro \
+      --replace "\$\$[QT_INSTALL_PLUGINS]" "$out/$qtPluginPrefix"
+  '';
+
+  meta = {
+    description = "Qt plugin for generating highly recognizable identicons";
+    homepage = "https://github.com/Nheko-Reborn/qt-jdenticon";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ unclechu ];
+  };
+})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 2e15947efd49..84b5ea164ffb 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -86,6 +86,8 @@ makeScopeWithSplicing' {
 
   qtutilities = callPackage ../development/libraries/qtutilities { };
 
+  qt-jdenticon = callPackage ../development/libraries/qt-jdenticon { };
+
   quazip = callPackage ../development/libraries/quazip { };
 
   qscintilla = callPackage ../development/libraries/qscintilla { };
