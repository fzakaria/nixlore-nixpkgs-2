From: "pigeonmoelleux" <pigeonmoelleux@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tachidesk-server: add nixos tests
Date: Wed, 27 Sep 2023 23:21:31 +0000
Message-ID: <257733.patch.bb52194e8eba@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733/commits/bb52194e8eba4b3b6c587c1453f514eeeec4c323
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/tachidesk-server.nix             | 46 ++++++++++++++++++++
 pkgs/by-name/ta/tachidesk-server/package.nix |  5 +++
 3 files changed, 52 insertions(+)
 create mode 100644 nixos/tests/tachidesk-server.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1dc5e1a1ecfd..fec3324030ae 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -867,6 +867,7 @@ in {
   systemd-userdbd = handleTest ./systemd-userdbd.nix {};
   systemd-homed = handleTest ./systemd-homed.nix {};
   systemtap = handleTest ./systemtap.nix {};
+  tachidesk-server = handleTest ./tachidesk-server.nix {};
   tandoor-recipes = handleTest ./tandoor-recipes.nix {};
   tang = handleTest ./tang.nix {};
   taskserver = handleTest ./taskserver.nix {};
diff --git a/nixos/tests/tachidesk-server.nix b/nixos/tests/tachidesk-server.nix
new file mode 100644
index 000000000000..b43049ef8d34
--- /dev/null
+++ b/nixos/tests/tachidesk-server.nix
@@ -0,0 +1,46 @@
+{ system ? builtins.currentSystem
+, pkgs
+, lib ? pkgs.lib
+}:
+let
+  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
+  inherit (lib) recursiveUpdate;
+
+  baseTestConfig = {
+    meta.maintainers = with lib.maintainers; [ ratcornu ];
+    nodes.machine = { pkgs, ... }: {
+      services.tachidesk-server = {
+        enable = true;
+        settings.server.port = 1234;
+      };
+    };
+    testScript = ''
+      machine.wait_for_unit("tachidesk-server.service")
+      machine.wait_for_open_port(1234)
+      machine.succeed("curl --fail http://localhost:1234/")
+    '';
+  };
+in
+
+{
+  without-auth = makeTest (recursiveUpdate baseTestConfig {
+    name = "tachidesk-server-without-auth";
+  });
+
+  with-auth = makeTest (recursiveUpdate baseTestConfig {
+    name = "tachidesk-server-with-auth";
+
+    nodes.machine = { pkgs, ... }: {
+      services.tachidesk-server = {
+        enable = true;
+
+        settings.server = {
+          port = 1234;
+          basicAuthEnabled = true;
+          basicAuthUsername = "alice";
+          basicAuthPasswordFile = pkgs.writeText "snakeoil-pass.txt" "pass";
+        };
+      };
+    };
+  });
+}
diff --git a/pkgs/by-name/ta/tachidesk-server/package.nix b/pkgs/by-name/ta/tachidesk-server/package.nix
index 08160c6603f3..9f448860bcda 100644
--- a/pkgs/by-name/ta/tachidesk-server/package.nix
+++ b/pkgs/by-name/ta/tachidesk-server/package.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , makeWrapper
 , jdk17_headless
+, nixosTests
 }:
 
 let
@@ -34,6 +35,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  passthru.tests = {
+    tachidesk-server = nixosTests.tachidesk-server;
+  };
+
   meta = with lib; {
     description = "A free and open source manga reader server that runs extensions built for Tachiyomi.";
     longDescription = ''
