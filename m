From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] msodbcsql17(darwin) provide odbcinst.ini
Date: Fri, 21 Jul 2023 10:24:59 +0000
Message-ID: <244648.patch.4df0585d5496@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648/commits/4df0585d5496175a920508ece2c8392ee7093c09
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/unixODBCDrivers/msodbc/darwin.nix    | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
index 8d85a371a8fc..177bedbfa122 100644
--- a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
@@ -1,10 +1,10 @@
 {
   darwin,
   fetchurl,
+  gnused,
   lib,
   libcxx,
   patchDylib,
-  ripgrep,
   stdenv,
   unixODBC,
 }:
@@ -25,13 +25,17 @@ in stdenv.mkDerivation {
   pname = "msodbc17";
   version = "17.10.4.1";
   src = fetchurl spec;
-  buildInputs = [ unixODBC ];
-  nativeBuildInputs = [ patchDylib ];
+  nativeBuildInputs = [ gnused patchDylib];
   installPhase = ''
     mkdir $out
     cp -r . $out
-    # TODO: Move it to /etc
-    rm $out/odbcinst.ini
+
+    # Setup odbcinst.ini for the driver to be found by unixODBC
+    # The file will have to be copied into a folder
+    #  and pointed to, which is possible with the env var ODBCSYSINI
+    # We can't put it into /etc/ as it would override other drivers
+    sed -i -e "s|Driver=.*|Driver=$(ls -1 $out/lib/*.dylib)|" \
+        $out/odbcinst.ini
   '';
   fixupPhase = ''
     runHook preFixup
