From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud25: 25.0.4 -> 25.0.5
Date: Sun, 26 Mar 2023 06:29:09 +0000
Message-ID: <223206.patch.bc4344fc718b@nixpkgs.nixlore.dev>
In-Reply-To: <223206@nixpkgs.nixlore.dev>
References: <223206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223206/commits/bc4344fc718b1010184464ffb8e5a98a3c1203e8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nextcloud/server/compare/v25.0.4...v25.0.5
(cherry picked from commit 8b4ba7023538316d77c0aa22084947c6553a21de)
---
 pkgs/servers/nextcloud/default.nix                            | 4 ++--
 .../0001-Setup-remove-custom-dbuser-creation-behavior.patch   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index ef85bd89efd2..050683428e99 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -57,8 +57,8 @@ in {
   };
 
   nextcloud25 = generic {
-    version = "25.0.4";
-    sha256 = "sha256-wyUeAIOpQwPi1piLNS87Mwgqeacmsw/3RnCbD+hpoaY=";
+    version = "25.0.5";
+    sha256 = "sha256-xtxjLYPGK9V0GvUzXcE7awzeYQZNPNmlHuDmtHeMqaU=";
   };
 
   nextcloud26 = generic {
diff --git a/pkgs/servers/nextcloud/patches/v25/0001-Setup-remove-custom-dbuser-creation-behavior.patch b/pkgs/servers/nextcloud/patches/v25/0001-Setup-remove-custom-dbuser-creation-behavior.patch
index 5aa71c58bfec..f4f1f748d9f7 100644
--- a/pkgs/servers/nextcloud/patches/v25/0001-Setup-remove-custom-dbuser-creation-behavior.patch
+++ b/pkgs/servers/nextcloud/patches/v25/0001-Setup-remove-custom-dbuser-creation-behavior.patch
@@ -138,7 +138,7 @@ index af816c7ad04..e49e5508e15 100644
 -				// Therefore we assume that the database is only used by one user/service which is Nextcloud
 -				// Additional services should get installed in a separate database in order to stay secure
 -				// Also see https://www.postgresql.org/docs/15/ddl-schemas.html#DDL-SCHEMAS-PATTERNS
--				$connectionMainDatabase->executeQuery('GRANT CREATE ON SCHEMA public TO ' . addslashes($this->dbUser));
+-				$connectionMainDatabase->executeQuery('GRANT CREATE ON SCHEMA public TO "' . addslashes($this->dbUser) . '"');
 -				$connectionMainDatabase->close();
 -			}
  
