From: "Max Gittelman" <mgittelman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] submodules document themselves
Date: Sat, 27 Jun 2020 02:19:42 +0000
Message-ID: <91649.patch.0d8e933fa563@nixpkgs.nixlore.dev>
In-Reply-To: <91649@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649/commits/0d8e933fa563a00c4245ada032a106b564724b71
X-GitHub-Login: maxgitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/datadog-agent.nix       | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index 455c3bffb797..92e5751c45dc 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -204,10 +204,19 @@ in {
 
     permissions = mkOption {
       description = "User and group permissions for datadog-agent";
-      type = types.attrs;
-      default = {
-        User = "datadog";
-        Group = "datadog";
+      type = with types; submodule {
+        options = {
+          User = mkOption {
+            description = "User permissions";
+            type = types.str;
+            default = "datadog";
+          };
+          Group = mkOption {
+            description = "Group permissions";
+            type = types.str;
+            default = "datadog";
+          };
+        };
       };
     };
 
