From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python310Packages.psycopg2cffi: prepare for pg_config moving to dev
Date: Sun, 03 Jul 2022 00:46:27 +0000
Message-ID: <179962.patch.716f239a2ae1@nixpkgs.nixlore.dev>
In-Reply-To: <179962@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962/commits/716f239a2ae1bb1f2f3bdf5cbbe9306960d47e52
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/psycopg2cffi/default.nix          | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
index a504c8484ab2..1d2ee52dd682 100644
--- a/pkgs/development/python-modules/psycopg2cffi/default.nix
+++ b/pkgs/development/python-modules/psycopg2cffi/default.nix
@@ -20,7 +20,17 @@ buildPythonPackage rec {
     sha256 = "09hsnjkix1c0vlhmfvrp8pchpnz2ya4xrchyq15czj527nx2dmy2";
   };
 
-  nativeBuildInputs = [ postgresql ];
+  nativeBuildInputs = [
+    # needed to find pg_config with strictDeps
+    # TODO: switch to pkg-config upstream
+    # https://github.com/psycopg/psycopg2/issues/1001
+    postgresql
+  ];
+
+  buildInputs = [
+    postgresql
+  ];
+
   propagatedBuildInputs = [ six cffi ];
   nativeCheckInputs = [ pytestCheckHook ];
 
