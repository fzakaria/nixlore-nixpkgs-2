From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/tests/funkwhale: init
Date: Sun, 26 Dec 2021 00:33:12 +0000
Message-ID: <152160.patch.022d4b7de55b@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160/commits/022d4b7de55b20b42a72fff6de252b6c2d83d7fa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/funkwhale.nix                   | 60 +++++++++++++++++++++
 pkgs/servers/web-apps/funkwhale/default.nix |  2 +
 3 files changed, 63 insertions(+)
 create mode 100644 nixos/tests/funkwhale.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 043d8a56d0c6..dacb26a9e816 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -166,6 +166,7 @@ in
   frr = handleTest ./frr.nix {};
   fsck = handleTest ./fsck.nix {};
   ft2-clone = handleTest ./ft2-clone.nix {};
+  funkwhale = handleTest ./funkwhale.nix {};
   gerrit = handleTest ./gerrit.nix {};
   geth = handleTest ./geth.nix {};
   ghostunnel = handleTest ./ghostunnel.nix {};
diff --git a/nixos/tests/funkwhale.nix b/nixos/tests/funkwhale.nix
new file mode 100644
index 000000000000..e55072d0bdf9
--- /dev/null
+++ b/nixos/tests/funkwhale.nix
@@ -0,0 +1,60 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+
+{
+  name = "funkwhale";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ hexa ];
+  };
+
+  machine = { ... }: {
+    networking.extraHosts = ''
+      127.0.0.1 funkwhale.local
+    '';
+
+    services.redis.servers.funkwhale = {
+      enable = true;
+      bind = "localhost";
+    };
+
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [ "funkwhale" ];
+      ensureUsers = [ {
+        name = "funkwhale";
+        ensurePermissions = {
+          "DATABASE funkwhale" = "ALL PRIVILEGES";
+        };
+      } ];
+    };
+
+    services.funkwhale = {
+      enable = true;
+      settings = {
+        FUNKWHALE_HOSTNAME = "funkwhale.local";
+        MUSIC_DIRECTORY_PATH = "/var/lib/funkwhale";
+        DATABASE_URL = "postgres:////run/postgresql/funkwhale";
+        CACHE_URL = "redis://localhost:6379/0";
+      };
+      superUserPasswordFile = pkgs.writeText "superuser-password-file" "insecure";
+    };
+  };
+
+  testScript =
+    ''
+      start_all()
+      machine.wait_for_unit("funkwhale-beat")
+      machine.wait_for_unit("funkwhale-worker")
+      machine.wait_for_unit("funkwhale-server")
+
+      machine.wait_for_open_port(5678)
+
+      # TODO: this fails because we are accessing the API directly and
+      # it expects to be reverse proxied and have the frontend
+      # accessible.
+      machine.succeed(
+          "${pkgs.curl}/bin/curl --fail http://funkwhale.local"
+      )
+
+      machine.shutdown()
+    '';
+})
diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
index b5cb764b6755..4ab9c285e1e1 100644
--- a/pkgs/servers/web-apps/funkwhale/default.nix
+++ b/pkgs/servers/web-apps/funkwhale/default.nix
@@ -7,6 +7,7 @@
 , fetchYarnDeps
 , jq
 , ffmpeg
+, nixosTests
 }:
 
 let
@@ -190,6 +191,7 @@ python.pkgs.buildPythonApplication rec {
     inherit frontend path python;
     pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
     updateScript = ./update.sh;
+    tests = { inherit (nixosTests) funkwhale; };
   };
 
   meta = with lib; {
