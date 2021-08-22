From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.snowflake-connector-python: remove outdated postPatch, unused inputs, update meta
Date: Sun, 22 Aug 2021 09:17:57 +0000
Message-ID: <135235.patch.8d2fd2d26ba2@nixpkgs.nixlore.dev>
In-Reply-To: <135235@nixpkgs.nixlore.dev>
References: <135235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135235/commits/8d2fd2d26ba297be68852db38f75fbfdc4a341b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snowflake-connector-python/default.nix             | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index fab1ff4e2ef9..0b0c961e7d09 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -10,7 +10,6 @@
 , future
 , idna
 , ijson
-, isPy3k
 , oscrypto
 , pyarrow
 , pyasn1-modules
@@ -54,14 +53,6 @@ buildPythonPackage rec {
     urllib3
   ];
 
-  postPatch = ''
-    # https://github.com/snowflakedb/snowflake-connector-python/issues/705
-    substituteInPlace setup.py \
-      --replace "idna>=2.5,<3" "idna" \
-      --replace "certifi<2021.0.0" "certifi" \
-      --replace "chardet>=3.0.2,<4" "chardet"
-  '';
-
   # Tests require encrypted secrets, see
   # https://github.com/snowflakedb/snowflake-connector-python/tree/master/.github/workflows/parameters
   doCheck = false;
@@ -75,5 +66,6 @@ buildPythonPackage rec {
     description = "Snowflake Connector for Python";
     homepage = "https://www.snowflake.com/";
     license = licenses.asl20;
+    maintainers = with maintainers; [ ];
   };
 }
