From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hbase: use jre8 instead of latest.
Date: Tue, 16 Nov 2021 14:16:38 +0000
Message-ID: <146248.patch.79dc6a56292e@nixpkgs.nixlore.dev>
In-Reply-To: <146248@nixpkgs.nixlore.dev>
References: <146248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146248/commits/79dc6a56292eb20676a07980528969ffcffcf340
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/hbase.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/hbase.nix b/nixos/modules/services/databases/hbase.nix
index 9132b7ed3569..ff01a1bcd98b 100644
--- a/nixos/modules/services/databases/hbase.nix
+++ b/nixos/modules/services/databases/hbase.nix
@@ -103,7 +103,8 @@ in {
       wantedBy = [ "multi-user.target" ];
 
       environment = {
-        JAVA_HOME = "${pkgs.jre}";
+        # JRE 15 removed option `UseConcMarkSweepGC` which is needed.
+        JAVA_HOME = "${pkgs.jre8}";
         HBASE_LOG_DIR = cfg.logDir;
       };
 
