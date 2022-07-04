From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/57] nixos/testing: Add pkgs parameter
Date: Mon, 04 Jul 2022 02:12:52 +0000
Message-ID: <180071.patch.b8b634cfeab6@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/b8b634cfeab6059ff9dfc29260b30a3247c7426d
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This parameter is for packages to use in VMs, unlike hostPkgs.
---
 nixos/lib/testing-python.nix |  1 +
 nixos/lib/testing/pkgs.nix   | 11 +++++++++++
 nixos/tests/3proxy.nix       |  4 ++--
 3 files changed, 14 insertions(+), 2 deletions(-)
 create mode 100644 nixos/lib/testing/pkgs.nix

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 22a1e1f7348a..930093711316 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -179,6 +179,7 @@ rec {
     ./testing/network.nix
     ./testing/nodes.nix
     ./testing/params.nix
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
index 6cc326e49873..647d9d57c7ff 100644
--- a/nixos/tests/3proxy.nix
+++ b/nixos/tests/3proxy.nix
@@ -1,4 +1,4 @@
-{ lib, hostPkgs, ... }: {
+{ lib, pkgs, ... }: {
   name = "3proxy";
   meta = with lib.maintainers; {
     maintainers = [ misuzu ];
@@ -133,7 +133,7 @@
     };
   };
 
-  testScript = let pkgs = hostPkgs; in ''
+  testScript = ''
     start_all()
 
     peer0.wait_for_unit("network-online.target")
