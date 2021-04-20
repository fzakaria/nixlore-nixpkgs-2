From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] hello: Use callPackage for test
Date: Tue, 20 Apr 2021 11:53:34 +0000
Message-ID: <119942.patch.40ab3b8738b4@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942/commits/40ab3b8738b4bb10ae849712c6bdc0fdf7564e3e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/default.nix | 11 +++--------
 pkgs/applications/misc/hello/test.nix    |  8 ++++++++
 2 files changed, 11 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/misc/hello/test.nix

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index 8d36b344a22d..0ea6570b3208 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -1,5 +1,5 @@
-{ lib
-, runCommand
+{ callPackage
+, lib
 , stdenv
 , fetchurl
 , nixos
@@ -28,12 +28,7 @@ stdenv.mkDerivation (self: {
         (nixos { environment.noXlibs = true; }).pkgs.hello;
   };
 
-  passthru.tests.run = runCommand "hello-test-run" {
-    nativeBuildInputs = [ self ];
-  } ''
-    diff -U3 --color=auto <(hello) <(echo 'Hello, world!')
-    touch $out
-  '';
+  passthru.tests.run = callPackage ./test.nix { hello = self; };
 
   meta = with lib; {
     description = "A program that produces a familiar, friendly greeting";
diff --git a/pkgs/applications/misc/hello/test.nix b/pkgs/applications/misc/hello/test.nix
new file mode 100644
index 000000000000..7acded2a16f2
--- /dev/null
+++ b/pkgs/applications/misc/hello/test.nix
@@ -0,0 +1,8 @@
+{ runCommand, hello }:
+
+runCommand "hello-test-run" {
+  nativeBuildInputs = [ hello ];
+} ''
+  diff -U3 --color=auto <(hello) <(echo 'Hello, world!')
+  touch $out
+''
