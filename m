From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.qtspell: init at 1.0.1
Date: Sat, 30 Sep 2023 04:30:23 +0000
Message-ID: <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
In-Reply-To: <258143@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143/commits/142346385c5b073ece5c6bb25412e290e706bc4e
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qtspell/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/libraries/qtspell/default.nix

diff --git a/pkgs/development/libraries/qtspell/default.nix b/pkgs/development/libraries/qtspell/default.nix
new file mode 100644
index 000000000000..1e5069d8b5d8
--- /dev/null
+++ b/pkgs/development/libraries/qtspell/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  doxygen,
+  enchant,
+  glib,
+  llvmPackages,
+  pkg-config,
+  qtbase,
+  qttools,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qtspell";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "manisandro";
+    repo = "qtspell";
+    rev = "${version}";
+    hash = "sha256-yaR3eCUbK2KTpvzO2G5sr+NEJ2mDnzJzzzwlU780zqU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    pkg-config
+    qttools
+  ];
+
+  buildInputs =
+    [
+      enchant
+      qtbase
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      glib
+      llvmPackages.clang
+    ];
+
+  cmakeFlags = [ "-DQT_VER=6" ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Provides spell-checking to Qt's text widgets, using the enchant spell-checking library";
+    homepage = "https://github.com/manisandro/qtspell";
+    changelog = "https://github.com/manisandro/qtspell/blob/version/NEWS";
+    maintainers = with maintainers; [ dansbandit ];
+    license = licenses.gpl3Only;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 366fa799fa0e..2e15947efd49 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -90,6 +90,8 @@ makeScopeWithSplicing' {
 
   qscintilla = callPackage ../development/libraries/qscintilla { };
 
+  qtspell = callPackage ../development/libraries/qtspell { };
+
   qwlroots = callPackage ../development/libraries/qwlroots {
     wlroots = pkgs.wlroots_0_17;
   };
