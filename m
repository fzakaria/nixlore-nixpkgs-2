From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! pythonPackages.crate: mark broken
Date: Mon, 12 Jul 2021 14:11:20 +0000
Message-ID: <130017.patch.ae94a0c644d6@nixpkgs.nixlore.dev>
In-Reply-To: <130017@nixpkgs.nixlore.dev>
References: <130017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130017/commits/ae94a0c644d685aba588de3366ef85f47c06fa64
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agate-sql/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/agate-sql/default.nix b/pkgs/development/python-modules/agate-sql/default.nix
index 1c0f7b58734b..68f166b3c7c5 100644
--- a/pkgs/development/python-modules/agate-sql/default.nix
+++ b/pkgs/development/python-modules/agate-sql/default.nix
@@ -22,11 +22,12 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ agate sqlalchemy ];
 
-  # crate is broken with SQLAlchemy > 1.3
-  # These tests rely on crate, and make the whole build fail
-  #checkInputs = [ crate nose geojson ];
+  # crate is broken in nixpkgs, with SQLAlchemy > 1.3
+  # Skip tests for now as they rely on it.
   doCheck = false;
 
+  checkInputs = [ crate nose geojson ];
+
   checkPhase = ''
     nosetests
   '';
