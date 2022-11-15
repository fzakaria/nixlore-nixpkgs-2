From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/release: Add some static interpreters and tools
Date: Tue, 15 Nov 2022 15:23:52 +0000
Message-ID: <201331.patch.01b38fa9d748@nixpkgs.nixlore.dev>
In-Reply-To: <201331@nixpkgs.nixlore.dev>
References: <201331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201331/commits/01b38fa9d7489ca7780035b1bd20133cf32ecc91
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 61116328b29f..76b791e21791 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -216,7 +216,7 @@ let
 
       pkgsLLVM.stdenv = [ "x86_64-linux" "aarch64-linux" ];
       pkgsMusl.stdenv = [ "x86_64-linux" "aarch64-linux" ];
-      pkgsStatic.stdenv = [ "x86_64-linux" "aarch64-linux" ];
+      inherit pkgsStatic;
 
       tests = packagePlatforms pkgs.tests;
 
@@ -233,4 +233,25 @@ let
       };
     } ));
 
+  # for inclusion into `jobs`, a selection of "core" packages.
+  # Currently: interpreters and essential tools.
+  # Some of these may also be built through aliases such as pkgs.<name>Static
+  pkgsStatic = {
+    stdenv = [ "x86_64-linux" "aarch64-linux" ];
+    nix = [ "x86_64-linux" "aarch64-linux" ];
+
+    # interpreters
+    bash = [ "x86_64-linux" "aarch64-linux" ];
+    bashInteractive = [ "x86_64-linux" "aarch64-linux" ];
+    dhall = [ "x86_64-linux" "aarch64-linux" ];
+    lua = [ "x86_64-linux" "aarch64-linux" ];
+    perl = [ "x86_64-linux" "aarch64-linux" ];
+    python3Minimal = [ "x86_64-linux" "aarch64-linux" ];
+    # currently broken: ruby = [ "x86_64-linux" "aarch64-linux" ];
+
+    busybox = [ "x86_64-linux" "aarch64-linux" ];
+    nano = [ "x86_64-linux" "aarch64-linux" ];
+    vim = [ "x86_64-linux" "aarch64-linux" ];
+  };
+
 in jobs
