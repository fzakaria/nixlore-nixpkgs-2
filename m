From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] nixosTests.avahi: Use module system based runner
Date: Mon, 06 Jun 2022 14:16:57 +0000
Message-ID: <176557.patch.ffbc7875c136@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/ffbc7875c13615c39007e38b6b1eed420139b390
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  3 +--
 nixos/tests/avahi.nix     | 57 +++++++++++++++++++--------------------
 2 files changed, 28 insertions(+), 32 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b0e1f4ce9af..20b1f9320c68 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -85,8 +85,7 @@ in {
   atop = handleTest ./atop.nix {};
   atuin = handleTest ./atuin.nix {};
   auth-mysql = handleTest ./auth-mysql.nix {};
-  avahi = handleTest ./avahi.nix {};
-  avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
+  avahi = runTest ./avahi.nix;
   babeld = handleTest ./babeld.nix {};
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bcachefs.nix {};
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index c53a95903291..6caea3b3323d 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -1,38 +1,35 @@
-{ system ? builtins.currentSystem
-, config ? {}
-, pkgs ? import ../.. { inherit system config; }
-# bool: whether to use networkd in the tests
-, networkd ? false
-} @ args:
-
 # Test whether `avahi-daemon' and `libnss-mdns' work as expected.
-import ./make-test-python.nix {
+{ lib, ... }:
+{
   name = "avahi";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [ eelco ];
   };
 
-  nodes = let
-    cfg = { ... }: {
-      services.avahi = {
-        enable = true;
-        nssmdns = true;
-        publish.addresses = true;
-        publish.domain = true;
-        publish.enable = true;
-        publish.userServices = true;
-        publish.workstation = true;
-        extraServiceFiles.ssh = "${pkgs.avahi}/etc/avahi/services/ssh.service";
-      };
-    } // pkgs.lib.optionalAttrs (networkd) {
-      networking = {
-        useNetworkd = true;
-        useDHCP = false;
-      };
+  matrix.variation.value.plain = { };
+  matrix.variation.value.networkd = {
+    defaults.networking = {
+      useNetworkd = true;
+      useDHCP = false;
+    };
+  };
+
+  defaults = { pkgs, ... }: {
+    services.avahi = {
+      enable = true;
+      nssmdns = true;
+      publish.addresses = true;
+      publish.domain = true;
+      publish.enable = true;
+      publish.userServices = true;
+      publish.workstation = true;
+      extraServiceFiles.ssh = "${pkgs.avahi}/etc/avahi/services/ssh.service";
     };
-  in {
-    one = cfg;
-    two = cfg;
+  };
+
+  nodes = {
+    one = { };
+    two = { };
   };
 
   testScript = ''
@@ -76,4 +73,4 @@ import ./make-test-python.nix {
     two.succeed("avahi-browse -r -t _ssh._tcp | tee out >&2")
     two.succeed("test `wc -l < out` -gt 0")
   '';
-} args
+}
