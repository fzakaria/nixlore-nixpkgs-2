From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.privatebin: init
Date: Fri, 26 May 2023 19:41:32 +0000
Message-ID: <234287.patch.49b7af8f96e6@nixpkgs.nixlore.dev>
In-Reply-To: <234287@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287/commits/49b7af8f96e6d33deef36e46b171f56eb470e9bc
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                    |   1 +
 nixos/tests/privatebin.nix                   | 100 +++++++++++++++++++
 pkgs/servers/web-apps/privatebin/default.nix |   5 +
 3 files changed, 106 insertions(+)
 create mode 100644 nixos/tests/privatebin.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3b4a39f5ff96..efe649863a62 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -645,6 +645,7 @@ in {
   printing-socket = handleTest ./printing.nix { socket = true; };
   printing-service = handleTest ./printing.nix { socket = false; };
   privacyidea = handleTest ./privacyidea.nix {};
+  privatebin = handleTest ./privatebin.nix {};
   privoxy = handleTest ./privoxy.nix {};
   prometheus = handleTest ./prometheus.nix {};
   prometheus-exporters = handleTest ./prometheus-exporters.nix {};
diff --git a/nixos/tests/privatebin.nix b/nixos/tests/privatebin.nix
new file mode 100644
index 000000000000..f08b0f9759a3
--- /dev/null
+++ b/nixos/tests/privatebin.nix
@@ -0,0 +1,100 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+
+  let
+    titleEnvFile = pkgs.writeText "pbin.env" ''
+      PRIVATEBIN_NAME=NixOS Bin
+    '';
+    mkNode = extraConfig: { ... }: {
+      environment.systemPackages = [
+        pkgs.pbincli
+      ];
+      services.privatebin = lib.recursiveUpdate
+        {
+          enable = true;
+          environmentFiles = [ titleEnvFile ];
+          settings = {
+            main.name._env = "PRIVATEBIN_NAME";
+            traffic.limit = 300;
+          };
+        }
+        extraConfig;
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+  in
+  {
+    name = "privatebin";
+    meta.maintainers = with lib.maintainers; [ e1mo ];
+
+    nodes = {
+      pgsql = mkNode {
+        databaseSetup = {
+          enable = true;
+          kind = "pgsql";
+        };
+      };
+      mysql = mkNode {
+        databaseSetup = {
+          enable = true;
+          kind = "mysql";
+        };
+      };
+      sqlite = mkNode {
+        databaseSetup = {
+          enable = true;
+          kind = "sqlite";
+        };
+      };
+      filesystem = mkNode {
+        settings = {
+          model.class = "Filesystem";
+          model_options.dir = "/var/lib/privatebin/data";
+        };
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      def get_id_links(output):
+        lines=paste_output.split("\n")
+        id=lines[3].split("\t")[1].strip()
+        link=lines[7].split("\t\t")[1].strip()
+        delete_link=lines[8].split("\t")[1].strip()
+        return (id,link,delete_link)
+
+      for machine in [pgsql,mysql,sqlite,filesystem]:
+        machine.wait_for_unit("phpfpm-privatebin.service")
+        machine.succeed("timedatectl set-time '2023-05-26 10:00'")
+        with subtest("Basic operations"):
+          machine.wait_until_succeeds("curl --fail --insecure -L http://localhost/", timeout=10)
+          assert "NixOS Bin" in machine.succeed("curl --fail --insecure -L http://localhost/")
+          paste_output=machine.succeed('pbincli send -s "http://localhost" -t "Hello, NixOS!"')
+          (id,link,delete_link) = get_id_links(paste_output)
+          machine.succeed(f'pbincli get -s "http://localhost" "{link}"')
+          machine.succeed(f'grep "Hello, NixOS!" paste-{id}.txt')
+          machine.succeed(f'pbincli delete -s "http://localhost" "{delete_link}"')
+          machine.fail(f'pbincli get -s "http://localhost" "{link}"')
+
+        machine.succeed("timedatectl set-time '2023-05-26 11:00:00'")
+        with subtest("Expiry"):
+          paste_output=machine.succeed('pbincli send -s "http://localhost" -t "This will expire soon" -E 5min')
+          (id,link,delete_link) = get_id_links(paste_output)
+          machine.succeed(f'pbincli get -s "http://localhost" "{link}"')
+          machine.succeed("timedatectl set-time '2023-05-26 11:05:30'")
+          machine.fail(f'pbincli get -s "http://localhost" "{link}"')
+
+        machine.succeed("timedatectl set-time '2023-05-26 12:00'")
+        with subtest("Burn after reading"):
+          paste_output=machine.succeed('pbincli send -s "http://localhost" -t "This will be burned" -B')
+          (id,link,delete_link) = get_id_links(paste_output)
+          machine.succeed(f'pbincli get -s "http://localhost" "{link}"')
+          machine.fail(f'pbincli get -s "http://localhost" "{link}"')
+
+        machine.succeed("timedatectl set-time '2023-05-26 13:00'")
+        with subtest("Ratelimit"):
+          machine.succeed('pbincli send -s "http://localhost" -t "This will be accepted"')
+          machine.fail('pbincli send -s "http://localhost" -t "This will get ratelimited"')
+
+        machine.shutdown()
+    '';
+  })
diff --git a/pkgs/servers/web-apps/privatebin/default.nix b/pkgs/servers/web-apps/privatebin/default.nix
index cb25fe13759f..49ce850ccefc 100644
--- a/pkgs/servers/web-apps/privatebin/default.nix
+++ b/pkgs/servers/web-apps/privatebin/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) privatebin;
+  };
+
   meta = with lib; {
     description = "Minimalist, open source online pastebin where the server has zero knowledge of pasted data";
     changelog = "https://github.com/PrivateBin/PrivateBin/blob/${version}/CHANGELOG.md";
