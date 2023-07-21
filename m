From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] msodbcsql17(darwin) add more meta information
Date: Fri, 21 Jul 2023 10:24:58 +0000
Message-ID: <244648.patch.93f2c9ed8c07@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648/commits/93f2c9ed8c0703c1d5256e9f72882a127c493cf1
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/unixODBCDrivers/msodbc/darwin.nix            | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
index 96be3e1e0295..8d85a371a8fc 100644
--- a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
@@ -48,10 +48,15 @@ in stdenv.mkDerivation {
 
   meta = with lib;{
     description = "ODBC Driver for Microsoft(R) SQL Server(R) 17";
+    hydraPlatforms = [];
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      michaelCTS
+    ];
     platforms = [
       "aarch64-darwin"
       "x86_64-darwin"
     ];
-    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
