From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/38] nixos/testing: Add pkgs parameter
Date: Fri, 16 Sep 2022 18:44:40 +0000
Message-ID: <191540.patch.a958a4aa009e@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/a958a4aa009e371d38936ef86a327cb9e6fb154a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This parameter is for packages to use in VMs, unlike hostPkgs.
---
 nixos/lib/testing-python.nix |  1 +
 nixos/lib/testing/pkgs.nix   | 11 +++++++++++
 nixos/tests/3proxy.nix       |  4 ++--
 nixos/tests/all-tests.nix    |  2 +-
 4 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 nixos/lib/testing/pkgs.nix

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index ab509c098d24..1c331a3c5162 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -177,6 +177,7 @@ rec {
     ./testing/name.nix
     ./testing/network.nix
     ./testing/nodes.nix
+    ./testing/pkgs.nix
     ./testing/run.nix
     ./testing/testScript.nix
     {
diff --git a/nixos/lib/testing/pkgs.nix b/nixos/lib/testing/pkgs.nix
new file mode 100644
index 000000000000..22dd586868e3
--- /dev/null
+++ b/nixos/lib/testing/pkgs.nix
@@ -0,0 +1,11 @@
+{ config, lib, hostPkgs, ... }:
+{
+  config = {
+    # default pkgs for use in VMs
+    _module.args.pkgs = hostPkgs;
+
+    defaults = {
+      # TODO: a module to set a shared pkgs, if options.nixpkgs.* is untouched by user (highestPrio) */
+    };
+  };
+}
diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
index 8127438fabd9..d367295e538b 100644
--- a/nixos/tests/3proxy.nix
+++ b/nixos/tests/3proxy.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ pkgs, ...} : {
+{ lib, pkgs, ... }: {
   name = "3proxy";
   meta = with pkgs.lib.maintainers; {
     maintainers = [ misuzu ];
@@ -186,4 +186,4 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         "${pkgs.wget}/bin/wget -e use_proxy=yes -e http_proxy=http://192.168.0.4:3128 -S -O /dev/null http://127.0.0.1:9999"
     )
   '';
-})
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index eb13e33bd9aa..b4f77557a40b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -44,7 +44,7 @@ let
     ;
 
 in {
-  _3proxy = handleTest ./3proxy.nix {};
+  _3proxy = runTest ./3proxy.nix;
   acme = handleTest ./acme.nix {};
   adguardhome = handleTest ./adguardhome.nix {};
   aesmd = handleTest ./aesmd.nix {};
