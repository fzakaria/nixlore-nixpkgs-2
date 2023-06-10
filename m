From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtc: fix cross
Date: Sat, 10 Jun 2023 19:49:47 +0000
Message-ID: <237100.patch.4cccbcd7688f@nixpkgs.nixlore.dev>
In-Reply-To: <237100@nixpkgs.nixlore.dev>
References: <237100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237100/commits/4cccbcd7688f0d002a344739a257cef0ec6b3bc6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation of dtc was broken by the build system change in
280160bd1d911ff4ccc7acfa493aff0362544700.

Currently dtc's configury fails for cross builds unless you disable
the tests at configurePhase-time.  Simply not running the test
target is insufficient.
---
 pkgs/development/compilers/dtc/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
index 44d98d8e36bd..66186d79b018 100644
--- a/pkgs/development/compilers/dtc/default.nix
+++ b/pkgs/development/compilers/dtc/default.nix
@@ -86,9 +86,15 @@ stdenv.mkDerivation rec {
     (lib.mesonBool "tests" doCheck)
   ];
 
-  # Checks are broken on aarch64 darwin
-  # https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-885892436
-  doCheck = !stdenv.isDarwin;
+  doCheck =
+    # Checks are broken on aarch64 darwin
+    # https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-885892436
+    !stdenv.isDarwin &&
+
+    # we must explicitly disable this here so that mesonFlags receives
+    # `-Dtests=disabled`; without it meson will attempt to run
+    # hostPlatform binaries during the configurePhase.
+    (with stdenv; buildPlatform.canExecute hostPlatform);
 
   meta = with lib; {
     description = "Device Tree Compiler";
