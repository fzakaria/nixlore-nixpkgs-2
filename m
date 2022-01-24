From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] trivial-builders/testGraphical: add
Date: Mon, 24 Jan 2022 21:38:16 +0000
Message-ID: <156613.patch.d406dc84158c@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/d406dc84158c9a62a16acc938169b6f6d936eaac
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows writing really simple NixOS tests for graphical programs that check that a program starts and displays a certain text with very little effort.
---
 pkgs/build-support/trivial-builders.nix | 27 +++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index a7120e334333..f239289648ff 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -814,4 +814,31 @@ rec {
       ${command} |& grep -Fw ${version}
       touch $out
     '';
+
+  testGraphical =
+    { package
+    , command ? "${package.meta.mainProgram or package.pname or package.name}"
+    , expectedText ? null
+    }: import ../../nixos/tests/make-test-python.nix ({ pkgs, ... }: {
+      machine = { ... }: {
+        imports = [ ../../nixos/tests/common/wayland-cage.nix ];
+        environment.systemPackages = [ package ];
+        services.cage.program = "${package}/bin/${command}";
+      };
+
+      enableOCR = expectedText != null;
+
+      testScript = ''
+        @polling_condition
+        def cage_running():
+          machine.require_unit_state("cage-tty1.service", "active")
+
+
+        machine.wait_for_unit("cage-tty1.service")
+        with cage_running:
+            machine.wait_until_succeeds("pgrep -f ${command}")
+            machine.wait_for_text("${expectedText}", verbose=True)
+            machine.screenshot("screen")
+      '';
+    });
 }
