From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6ct: init at 0.8
Date: Sat, 15 Apr 2023 14:46:22 +0000
Message-ID: <226294.patch.bf5c5c6f4903@nixpkgs.nixlore.dev>
In-Reply-To: <226294@nixpkgs.nixlore.dev>
References: <226294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226294/commits/bf5c5c6f4903ba511bee4821805e3102ddd4647c
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fork of qt5ct with Qt6 support: https://github.com/trialuser02/qt6ct
---
 pkgs/tools/misc/qt6ct/default.nix | 32 +++++++++++++++++++++++++++++++
 pkgs/top-level/qt6-packages.nix   |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/qt6ct/default.nix

diff --git a/pkgs/tools/misc/qt6ct/default.nix b/pkgs/tools/misc/qt6ct/default.nix
new file mode 100644
index 000000000000..35ebf1f5a52e
--- /dev/null
+++ b/pkgs/tools/misc/qt6ct/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchFromGitHub, qtbase, qtsvg, qttools, qmake, wrapQtAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "qt6ct";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "trialuser02";
+    repo = pname;
+    rev = version;
+    hash = "sha256-BFE5aUgn3uFJWTgd4sUwP2L9RZwwwr5jVtAapA9vYbA=";
+  };
+
+  nativeBuildInputs = [ qmake qttools wrapQtAppsHook ];
+
+  buildInputs = [ qtbase qtsvg ];
+
+  qmakeFlags = [
+    "LRELEASE_EXECUTABLE=${lib.getDev qttools}/bin/lrelease"
+    "PLUGINDIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
+    "LIBDIR=${placeholder "out"}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Qt6 Configuration Tool";
+    homepage = "https://github.com/trialuser02/qt6ct";
+    changelog = "https://github.com/trialuser02/qt6ct/releases/tag/${version}";
+    platforms = platforms.linux;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ Flakebi ];
+  };
+}
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 9d6a58cb3b52..a7e51d5b85f9 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -42,4 +42,6 @@ in
     qt6Support = true;
     suffix = "qt6";
   };
+
+  qt6ct = callPackage ../tools/misc/qt6ct { };
 })))
