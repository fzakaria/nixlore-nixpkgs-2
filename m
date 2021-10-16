From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] qt6.qtdeclarative: enable splitBuildInstall TODO rebase remove
Date: Sat, 16 Oct 2021 14:45:31 +0000
Message-ID: <141883.patch.77c32224c3b1@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/77c32224c3b1050fe5953b649dd83182720648a2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-6/modules/qtdeclarative.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index 35382f9f2c78..529db9549fed 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -27,4 +27,13 @@ qtModule {
     "bin/qmlscene"
     "bin/qmltestrunner"
   ];
+
+  # debug: install is failing
+  splitBuildInstall = {
+    # needed to disable rebuild
+    # TODO simpler way? cmake hooks trigger rebuild?
+    installPhase = ''
+      cmake -P cmake_install.cmake
+    '';
+  };
 }
