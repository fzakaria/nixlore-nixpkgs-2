From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fabs: Don't use alias for python-dateutil
Date: Tue, 11 Apr 2023 11:55:20 +0000
Message-ID: <225732.patch.853a90c2d7fd@nixpkgs.nixlore.dev>
In-Reply-To: <225732@nixpkgs.nixlore.dev>
References: <225732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225732/commits/853a90c2d7fd88fe3d1c740df87f7397cef96cfb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks evaluation without aliases enabled.
---
 pkgs/tools/backup/fabs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/fabs/default.nix b/pkgs/tools/backup/fabs/default.nix
index 9a2a6045c142..47e36b2139fa 100644
--- a/pkgs/tools/backup/fabs/default.nix
+++ b/pkgs/tools/backup/fabs/default.nix
@@ -23,7 +23,7 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     alembic
-    dateutil
+    python-dateutil
     pyyaml
     setuptools
     sqlalchemy
