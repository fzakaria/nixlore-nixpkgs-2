From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qt5: move buildPackages.stdenv.cc to pkgsBuildBuild
Date: Thu, 09 Mar 2023 09:43:56 +0000
Message-ID: <220310.patch.ceb4d990d2b8@nixpkgs.nixlore.dev>
In-Reply-To: <220310@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310/commits/ceb4d990d2b8d3f9ef82333e6ab5b51022558e41
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended here:
https://github.com/NixOS/nixpkgs/pull/220310#issuecomment-1464158888

The non-idiomatic `if..then..else null` is to prevent a mass-rebuild
sending this to staging.  I can submit a separate PR to staging to
change it to the `lib.optional` idiom if this bothers people.
---
 pkgs/development/libraries/qt-5/qtModule.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 39b82912e0cb..9ea90bfcf0b6 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -22,11 +22,16 @@ mkDerivation (args // {
   patches = (args.patches or []) ++ (patches.${pname} or []);
 
   nativeBuildInputs = (args.nativeBuildInputs or [])
-    ++ [ perl self.qmake ]
-    # `qmake` expects to find `cc` (with no prefix) in the
-    # `$PATH`, so the following is needed even if
-    # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
-    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc;
+    ++ [ perl self.qmake ];
+
+  # `qmake` expects to find `cc` (with no prefix) in the
+  # `$PATH`, so the following is needed even if
+  # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
+  pkgsBuildBuild =
+    if (stdenv.hostPlatform != stdenv.buildPlatform)
+    then [ buildPackages.stdenv.cc ]
+    else null;
+
   propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
 
   outputs = args.outputs or [ "out" "dev" ];
