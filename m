From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] increase diskSize for neo4j test to avoid No space left on device exception
Date: Thu, 30 Jun 2022 13:29:06 +0000
Message-ID: <179710.patch.7bd6c63f7c44@nixpkgs.nixlore.dev>
In-Reply-To: <179710@nixpkgs.nixlore.dev>
References: <179710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179710/commits/7bd6c63f7c44fdd77ee2cb95b68c3cc9f0ca8c33
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/neo4j.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/neo4j.nix b/nixos/tests/neo4j.nix
index 936d23ee1b70..ca60f6cd8931 100644
--- a/nixos/tests/neo4j.nix
+++ b/nixos/tests/neo4j.nix
@@ -2,10 +2,13 @@ import ./make-test-python.nix {
   name = "neo4j";
 
   nodes = {
-    master =
+    server =
       { ... }:
 
       {
+	# virtualisation.memorySize = 4096;
+	virtualisation.diskSize = 1024;
+
         services.neo4j.enable = true;
         # require tls certs to be available
         services.neo4j.https.enable = false;
@@ -16,8 +19,8 @@ import ./make-test-python.nix {
   testScript = ''
     start_all()
 
-    master.wait_for_unit("neo4j")
-    master.wait_for_open_port(7474)
-    master.succeed("curl -f http://localhost:7474/")
+    server.wait_for_unit("neo4j")
+    server.wait_for_open_port(7474)
+    server.succeed("curl -f http://localhost:7474/")
   '';
 }
