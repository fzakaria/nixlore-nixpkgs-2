From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] nixos/tests/web-apps/baserow: init
Date: Fri, 09 Jun 2023 16:32:46 +0000
Message-ID: <236877.patch.a7086efd42bc@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/a7086efd42bcda0a2c8b1f3b410a7a256579024b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/web-apps/baserow.nix | 35 ++++++++++++++++++++++++++++++++
 pkgs/servers/baserow/default.nix |  5 +++++
 3 files changed, 41 insertions(+)
 create mode 100644 nixos/tests/web-apps/baserow.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e597a26f31bb..e3fe429fb247 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -118,6 +118,7 @@ in {
   avahi = handleTest ./avahi.nix {};
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
   babeld = handleTest ./babeld.nix {};
+  baserow = handleTest ./web-apps/baserow.nix {};
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bcachefs.nix {};
   beanstalkd = handleTest ./beanstalkd.nix {};
diff --git a/nixos/tests/web-apps/baserow.nix b/nixos/tests/web-apps/baserow.nix
new file mode 100644
index 000000000000..43843135dbce
--- /dev/null
+++ b/nixos/tests/web-apps/baserow.nix
@@ -0,0 +1,35 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "baserow";
+
+  meta = with lib.maintainers; {
+    maintainers = [ raitobezarius julienmalka ];
+  };
+
+  nodes.machine = { ... }: {
+    services.baserow = {
+      enable = true;
+      environment = {
+        BASEROW_PUBLIC_URL = "http://localhost";
+      };
+      # Do not do this in production.
+      secretFile = pkgs.writeText "secret" ''
+      SECRET_KEY=aaaaaaaaaaaaaaaaaaaaaaaa
+      '';
+    };
+  };
+
+  testScript = { nodes }: ''
+    machine.start()
+    machine.wait_for_unit("baserow.target")
+    machine.wait_for_open_port(8000)
+
+    print(machine.succeed(
+        "curl -H 'Host: localhost' -sSfL http://[::1]:8000/api/settings/"
+    ))
+    # [::1] is not an allowed host.
+    machine.fail(
+        "curl -sSfL http://[::1]:8000/api/settings/"
+    )
+
+  '';
+})
diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index 2f8fd4ae8ee4..a39826a8bda3 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -3,6 +3,7 @@
 , makeWrapper
 , python3
 , antlr4_9
+, nixosTests
 }:
 
 let
@@ -154,7 +155,11 @@ with python.pkgs; buildPythonApplication rec {
     inherit python;
     pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
 
+    tests = {
+      inherit (nixosTests) baserow;
+    };
   };
+
   meta = with lib; {
     description = "No-code database and Airtable alternative";
     homepage = "https://baserow.io";
