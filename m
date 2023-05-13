From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/pretalx: init
Date: Sat, 13 May 2023 15:38:56 +0000
Message-ID: <231684.patch.95ad4a5c2f3d@nixpkgs.nixlore.dev>
In-Reply-To: <231684@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684/commits/95ad4a5c2f3d61a0635ad8686467233bb4567635
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/web-apps/pretalx.nix | 35 ++++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 nixos/tests/web-apps/pretalx.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 982f4315ca32..9506b5fdd376 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -615,6 +615,7 @@ in {
   power-profiles-daemon = handleTest ./power-profiles-daemon.nix {};
   pppd = handleTest ./pppd.nix {};
   predictable-interface-names = handleTest ./predictable-interface-names.nix {};
+  pretalx = runTest ./web-apps/pretalx.nix;
   printing-socket = handleTest ./printing.nix { socket = true; };
   printing-service = handleTest ./printing.nix { socket = false; };
   privacyidea = handleTest ./privacyidea.nix {};
diff --git a/nixos/tests/web-apps/pretalx.nix b/nixos/tests/web-apps/pretalx.nix
new file mode 100644
index 000000000000..5e03e3b559f4
--- /dev/null
+++ b/nixos/tests/web-apps/pretalx.nix
@@ -0,0 +1,35 @@
+{ lib, ... }:
+{
+  name = "pretalx";
+  meta.maintainers = with lib.maintainers; [
+    hexa
+  ];
+
+  nodes = {
+    pretalx = { ... }: {
+      networking.extraHosts = ''
+        127.0.0.1 talks.local
+      '';
+
+      services.nginx.enable = true;
+      services.postgresql.enable = true;
+
+      services.pretalx = {
+        enable = true;
+        nginx.domain = "talks.local";
+        settings = {
+          site.url = "http://talks.local";
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    pretalx.wait_for_unit("pretalx-web.service")
+    pretalx.wait_for_unit("pretalx-worker.service")
+
+    pretalx.wait_until_succeeds("curl -q --fail http://talks.local/orga/")
+  '';
+}
