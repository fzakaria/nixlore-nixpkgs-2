From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/neo4j: use full systemd unit name
Date: Tue, 31 Aug 2021 15:06:31 +0000
Message-ID: <136300.patch.690117e47e16@nixpkgs.nixlore.dev>
In-Reply-To: <136300@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300/commits/690117e47e1619cd8b56edbec43d107f99cab306
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/neo4j.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/neo4j.nix b/nixos/tests/neo4j.nix
index 1eef7b545b7e..1386e6a48a4d 100644
--- a/nixos/tests/neo4j.nix
+++ b/nixos/tests/neo4j.nix
@@ -19,7 +19,7 @@ import ./make-test-python.nix {
   testScript = ''
     start_all()
 
-    server.wait_for_unit("neo4j")
+    server.wait_for_unit("neo4j.service")
     server.wait_for_open_port(7474)
     server.succeed("curl -f http://localhost:7474/")
   '';
