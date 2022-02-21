From: "sweenu" <brunoinec@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcli: 3.3.1 -> 3.4.0
Date: Mon, 21 Feb 2022 23:43:59 +0000
Message-ID: <161292.patch.168e6a4ccb3f@nixpkgs.nixlore.dev>
In-Reply-To: <161292@nixpkgs.nixlore.dev>
References: <161292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161292/commits/168e6a4ccb3f57da9d0fcd3671727cfc630da8e6
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/pgcli/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/database/pgcli/default.nix b/pkgs/development/tools/database/pgcli/default.nix
index e8f053679c32..c29024594795 100644
--- a/pkgs/development/tools/database/pgcli/default.nix
+++ b/pkgs/development/tools/database/pgcli/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , buildPythonApplication
 , fetchPypi
 , isPy3k
@@ -16,17 +17,18 @@
 , pendulum
 , pytestCheckHook
 , mock
+, sshtunnel
 }:
 
 buildPythonApplication rec {
   pname = "pgcli";
-  version = "3.3.1";
+  version = "3.4.0";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-/MyeVcpopK0Ih6z6KZGvs7ivk/PM6a2iSeatiYeZM6E=";
+    sha256 = "sha256-1WbG7amarRonaAvf10ZX4lvAWG0E6vCxYmu1i951z7Y=";
   };
 
   propagatedBuildInputs = [
@@ -42,6 +44,7 @@ buildPythonApplication rec {
     setproctitle
     keyring
     pendulum
+    sshtunnel
   ];
 
   checkInputs = [ pytestCheckHook mock ];
