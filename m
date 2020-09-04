From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/packetbeat: Nixified the YAML in strings
Date: Fri, 04 Sep 2020 19:43:08 +0000
Message-ID: <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
In-Reply-To: <97152@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152/commits/e4fd8ffa5444cab4fc67f0500744ff409d546f8a
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/packetbeat.nix | 33 +++++++++++++------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
index cfe84ddc1922..f711046dbbd8 100644
--- a/nixos/modules/services/logging/packetbeat.nix
+++ b/nixos/modules/services/logging/packetbeat.nix
@@ -234,16 +234,29 @@ in
         };
       };
       processors = mkDefault [
-        ''
-          if.contains.tags: forwarded
-          then:
-            - drop_fields:
-              fields: [host]
-          else:
-            - add_host_metadata: ~
-        ''
-        "add_cloud_metadata: ~"
-        "add_docker_metadata: ~"
+        {
+          "if.contains.tags" = "forwarded";
+          "then" = [
+            {
+              drop_fields = {
+                fields = [
+                  "host"
+                ];
+              };
+            }
+          ];
+          "else" = [
+            {
+              add_host_metadata = null;
+            }
+          ];
+        }
+        {
+          add_cloud_metadata = null;
+        }
+        {
+          add_docker_metadata = null;
+        }
       ];
     };
 
