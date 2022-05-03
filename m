From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qt5: expose used stdenv
Date: Tue, 03 May 2022 10:08:34 +0000
Message-ID: <171380.patch.e2bc1cc04d74@nixpkgs.nixlore.dev>
In-Reply-To: <171380@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380/commits/e2bc1cc04d74e1cb907aa23b6e6f01691fab19c3
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.12/default.nix | 2 ++
 pkgs/development/libraries/qt-5/5.14/default.nix | 2 ++
 pkgs/development/libraries/qt-5/5.15/default.nix | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
index 2b8dccf162c9..d2eb3a3d3171 100644
--- a/pkgs/development/libraries/qt-5/5.12/default.nix
+++ b/pkgs/development/libraries/qt-5/5.12/default.nix
@@ -235,6 +235,8 @@ let
         };
       } ../hooks/qmake-hook.sh;
 
+      inherit stdenv;
+
       wrapQtAppsHook = makeSetupHook {
         deps = [ self.qtbase.dev makeWrapper ]
           ++ lib.optional stdenv.isLinux self.qtwayland.dev;
diff --git a/pkgs/development/libraries/qt-5/5.14/default.nix b/pkgs/development/libraries/qt-5/5.14/default.nix
index b95d49fef876..3538ca8ca13b 100644
--- a/pkgs/development/libraries/qt-5/5.14/default.nix
+++ b/pkgs/development/libraries/qt-5/5.14/default.nix
@@ -233,6 +233,8 @@ let
         };
       } ../hooks/qmake-hook.sh;
 
+      inherit stdenv;
+
       wrapQtAppsHook = makeSetupHook {
         deps = [ self.qtbase.dev makeWrapper ]
           ++ lib.optional stdenv.isLinux self.qtwayland.dev;
diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 763bfc675cbe..e3d63f9ea21c 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -191,6 +191,8 @@ let
         };
       } ../hooks/qmake-hook.sh;
 
+      inherit stdenv;
+
       wrapQtAppsHook = makeSetupHook {
         deps = [ self.qtbase.dev makeWrapper ]
           ++ lib.optional stdenv.isLinux self.qtwayland.dev;
