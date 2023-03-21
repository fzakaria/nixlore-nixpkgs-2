From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/tests/caddy2-etag: rename to caddy-etag
Date: Tue, 21 Mar 2023 13:42:05 +0000
Message-ID: <222354.patch.3dfc5517f9c9@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354/commits/3dfc5517f9c94f321a56ab5a3ff24d470fe753b7
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  2 +-
 nixos/tests/caddy-etag.nix     | 18 ++++++++++++++++++
 nixos/tests/caddy2-etag.nix    | 18 ------------------
 pkgs/servers/caddy/default.nix |  2 +-
 4 files changed, 20 insertions(+), 20 deletions(-)
 create mode 100644 nixos/tests/caddy-etag.nix
 delete mode 100644 nixos/tests/caddy2-etag.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d68745fa5b3f..b4d160477f9b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -114,7 +114,7 @@ in {
   buildbot = handleTest ./buildbot.nix {};
   buildkite-agents = handleTest ./buildkite-agents.nix {};
   caddy = handleTest ./caddy.nix {};
-  caddy2-etag = handleTest ./caddy2-etag.nix {};
+  caddy-etag = handleTest ./caddy-etag.nix {};
   cadvisor = handleTestOn ["x86_64-linux"] ./cadvisor.nix {};
   cage = handleTest ./cage.nix {};
   cagebreak = handleTest ./cagebreak.nix {};
diff --git a/nixos/tests/caddy-etag.nix b/nixos/tests/caddy-etag.nix
new file mode 100644
index 000000000000..815311661271
--- /dev/null
+++ b/nixos/tests/caddy-etag.nix
@@ -0,0 +1,18 @@
+import ./common/etag {
+  name = "caddy-etag";
+
+  serverConfig = { config, pkgs, ... }: {
+    services.caddy = {
+      enable = true;
+      virtualHosts."server:80".extraConfig = ''
+        handle_path /symlink/* {
+          root * ${config.test-support.etag.root}
+          file_server
+        }
+
+        root * ${config.test-support.etag.root}
+        file_server
+      '';
+    };
+  };
+}
diff --git a/nixos/tests/caddy2-etag.nix b/nixos/tests/caddy2-etag.nix
deleted file mode 100644
index 7b4b77484253..000000000000
--- a/nixos/tests/caddy2-etag.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-import ./common/etag {
-  name = "caddy2-etag";
-
-  serverConfig = { config, pkgs, ... }: {
-    services.caddy = {
-      enable = true;
-      virtualHosts."server:80".extraConfig = ''
-        handle_path /symlink/* {
-          root * ${config.test-support.etag.root}
-          file_server
-        }
-
-        root * ${config.test-support.etag.root}
-        file_server
-      '';
-    };
-  };
-}
diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index 70b54dd87abc..e1b4fcb973d8 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -61,7 +61,7 @@ buildGoModule {
   '';
 
   passthru.tests = {
-    inherit (nixosTests) caddy;
+    inherit (nixosTests) caddy caddy-etag;
     version = testers.testVersion {
       command = "${caddy}/bin/caddy version";
       package = caddy;
