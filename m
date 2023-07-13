From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test.cross.mbuffer: init
Date: Thu, 13 Jul 2023 10:47:49 +0000
Message-ID: <243248.patch.18bbf33b3828@nixpkgs.nixlore.dev>
In-Reply-To: <243248@nixpkgs.nixlore.dev>
References: <243248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243248/commits/18bbf33b382828c495c33619e692f5978fa7c8a2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a test case for the tricky issue encountered in

  https://github.com/NixOS/nixpkgs/issues/213453
---
 pkgs/test/cross/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index beb64df19577..a5144fe2cef6 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -110,4 +110,14 @@ let
 in {
   gcc = (lib.mapAttrs (_: mapMultiPlatformTest (system: system // {useLLVM = false;})) tests);
   llvm = (lib.mapAttrs (_: mapMultiPlatformTest (system: system // {useLLVM = true;})) tests);
+
+  # see https://github.com/NixOS/nixpkgs/issues/213453
+  # this is a good test of a lot of tricky glibc/libgcc corner cases
+  mbuffer = let
+    mbuffer = pkgs.pkgsCross.aarch64-multiplatform.mbuffer;
+    emulator = with lib.systems; (elaborate examples.aarch64-multiplatform).emulator pkgs;
+  in
+    pkgs.runCommand "test-mbuffer" {} ''
+      echo hello | ${emulator} ${mbuffer}/bin/mbuffer
+    '';
 }
