From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd-coredump: improve disabled state
Date: Mon, 01 Aug 2022 07:04:10 +0000
Message-ID: <182577.c1200796684@nixpkgs.nixlore.dev>
In-Reply-To: <182577@nixpkgs.nixlore.dev>
References: <182577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182577#issuecomment-1200796684
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@squalus I couldn't get the specialisation to work either, but based on `squalus/coredump-specialisation` I refactored the test to use two VMs with slightly different configs:
```
From de6188983eedefed1200cff1282ae000bc6b7531 Mon Sep 17 00:00:00 2001
From: Florian Klink <flokli@flokli.de>
Date: Mon, 1 Aug 2022 14:00:57 +0700
Subject: [PATCH] nixosTests.systemd-coredump: resort to two machines

It seems the specialisation feature doesn't work.

Build two closures and run the tests with two different VMs for the time
being.
---
 nixos/tests/systemd-coredump.nix | 43 ++++++++++++++++----------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
index e18bb0c1b72..24d6653b4c7 100644
--- a/nixos/tests/systemd-coredump.nix
+++ b/nixos/tests/systemd-coredump.nix
@@ -4,6 +4,15 @@ let
 
   crasher = pkgs.writeCBin "crasher" "int main;";
 
+  commonConfig = {
+    systemd.services.crasher.serviceConfig = {
+      ExecStart = "${crasher}/bin/crasher";
+      StateDirectory = "crasher";
+      WorkingDirectory = "%S/crasher";
+      Restart = "no";
+    };
+  };
+
 in
 
 {
@@ -12,34 +21,24 @@ in
     maintainers = [ squalus ];
   };
 
-  nodes.machine = { pkgs, lib, ... }: {
-    systemd.services.crasher.serviceConfig = {
-      ExecStart = "${crasher}/bin/crasher";
-      StateDirectory = "crasher";
-      WorkingDirectory = "%S/crasher";
-      Restart = "no";
-    };
-
-    specialisation.disabled.configuration.systemd = {
-      coredump.enable = false;
-      package = pkgs.systemd.override {
-        withCoredump = false;
-      };
+  nodes.machine1 = { pkgs, lib, ... }: commonConfig;
+  nodes.machine2 = { pkgs, lib, ... }: commonConfig // {
+    systemd.coredump.enable = false;
+    systemd.package = pkgs.systemd.override {
+      withCoredump = false;
     };
-
   };
 
   testScript = ''
     with subtest("systemd-coredump enabled"):
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_unit("systemd-coredump.socket")
-      machine.systemctl("start crasher");
-      machine.wait_until_succeeds("coredumpctl list | grep crasher", timeout=10)
-      machine.fail("stat /var/lib/crasher/core")
+      machine1.wait_for_unit("multi-user.target")
+      machine1.wait_for_unit("systemd-coredump.socket")
+      machine1.systemctl("start crasher");
+      machine1.wait_until_succeeds("coredumpctl list | grep crasher", timeout=10)
+      machine1.fail("stat /var/lib/crasher/core")
 
     with subtest("systemd-coredump disabled"):
-      machine.succeed("/run/current-system/specialisation/disabled/bin/switch-to-configuration test")
-      machine.systemctl("start crasher");
-      machine.wait_until_succeeds("stat /var/lib/crasher/core", timeout=10)
+      machine2.systemctl("start crasher");
+      machine2.wait_until_succeeds("stat /var/lib/crasher/core", timeout=10)
   '';
 })
-- 
2.37.1
```
Maybe we can merge it like this until we figure out how to get the specialisation stuff to work?
