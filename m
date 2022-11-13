From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/78] flutter: Add fake SDK derivation
Date: Sun, 13 Nov 2022 13:25:27 +0000
Message-ID: <201027.patch.9c6c81dc4914@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/9c6c81dc4914cc40db32f2ebd351b80f0f9e6576
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix  |  3 ++-
 pkgs/development/compilers/flutter/fake-sdk.nix | 15 +++++++++++++++
 pkgs/development/compilers/flutter/fhs.nix      |  1 +
 3 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/flutter/fake-sdk.nix

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 50752b01ec7b..ab91e946cbbd 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -3,6 +3,7 @@ let
   mkFlutter = opts: callPackage (import ./flutter.nix opts) { };
   wrapFlutter = flutter: callPackage (import ./wrapper.nix) { flutter = flutter; };
   mkFlutterFHS = flutter: callPackage (import ./fhs.nix) { flutter = flutter; };
+  mkFakeSdk = flutter: callPackage (import ./fake-sdk.nix) { flutter = flutter; };
   getPatches = dir:
     let files = builtins.attrNames (builtins.readDir dir);
     in map (f: dir + ("/" + f)) files;
@@ -28,7 +29,7 @@ let
   };
 in
 {
-  inherit mkFlutter wrapFlutter mkFlutterFHS flutterDrv;
+  inherit mkFlutter wrapFlutter mkFlutterFHS mkFakeSdk flutterDrv;
   stable = flutterDrv {
     version = "3.3.3";
     dartVersion = "2.18.2";
diff --git a/pkgs/development/compilers/flutter/fake-sdk.nix b/pkgs/development/compilers/flutter/fake-sdk.nix
new file mode 100644
index 000000000000..e540cf1fa1c4
--- /dev/null
+++ b/pkgs/development/compilers/flutter/fake-sdk.nix
@@ -0,0 +1,15 @@
+{ flutter, symlinkJoin }:
+
+symlinkJoin {
+  name = "flutter-fake-${flutter.name}";
+  paths = [ flutter flutter.unwrapped ];
+
+  inherit (flutter) passthru;
+
+  meta = flutter.meta // {
+    longDescription = ''
+      ${flutter.meta.longDescription}
+      Modified binaries are linked into the original SDK directory for use with tools that use the whole SDK.
+    '';
+  };
+}
diff --git a/pkgs/development/compilers/flutter/fhs.nix b/pkgs/development/compilers/flutter/fhs.nix
index bbba89843e8d..9488e2724a77 100644
--- a/pkgs/development/compilers/flutter/fhs.nix
+++ b/pkgs/development/compilers/flutter/fhs.nix
@@ -65,6 +65,7 @@ let
       mkFlutterApp = callPackage ../../../build-support/flutter {
         flutter = callPackage ./fhs.nix { supportsAndroidEmulator = false; };
       };
+      fakeSdk = callPackage ./fake-sdk.nix { flutter = self; };
     };
 
     meta = flutter.meta // {
