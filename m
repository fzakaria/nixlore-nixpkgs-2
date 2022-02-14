From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xxh: limit the supported Python releases
Date: Mon, 14 Feb 2022 10:38:22 +0000
Message-ID: <159971.patch.3c583540a8f6@nixpkgs.nixlore.dev>
In-Reply-To: <159971@nixpkgs.nixlore.dev>
References: <159971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159971/commits/3c583540a8f68f4fbd2fb660b20a467e90f20519
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xxh/default.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
index d86f1897eeb5..386b8cafbd12 100644
--- a/pkgs/tools/networking/xxh/default.nix
+++ b/pkgs/tools/networking/xxh/default.nix
@@ -1,8 +1,19 @@
-{ lib, fetchFromGitHub, buildPythonApplication, pexpect, pyyaml, openssh, nixosTests }:
+{ lib
+, fetchFromGitHub
+, buildPythonApplication
+, pexpect
+, pyyaml
+, openssh
+, nixosTests
+, pythonOlder
+}:
 
 buildPythonApplication rec{
   pname = "xxh";
   version = "0.8.9";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = pname;
@@ -11,16 +22,20 @@ buildPythonApplication rec{
     hash = "sha256-Uo7xFwE9e5MFWDlNWq15kg+4xf/hF4WGUNTpTK+rgVg=";
   };
 
-  propagatedBuildInputs = [ pexpect pyyaml openssh ];
+  propagatedBuildInputs = [
+    pexpect
+    pyyaml
+    openssh
+  ];
 
   passthru.tests = {
     inherit (nixosTests) xxh;
   };
 
   meta = with lib; {
-    description = "Bring your favorite shell wherever you go through ssh";
+    description = "Bring your favorite shell wherever you go through SSH";
     homepage = "https://github.com/xxh/xxh";
     license = licenses.bsd2;
-    maintainers = [ maintainers.pasqui23 ];
+    maintainers = with maintainers; [ pasqui23 ];
   };
 }
