From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pytapo: 2.9.2 -> 3.1.6
Date: Thu, 23 Feb 2023 14:01:32 +0000
Message-ID: <217847.patch.3f4b2c4334ef@nixpkgs.nixlore.dev>
In-Reply-To: <217847@nixpkgs.nixlore.dev>
References: <217847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217847/commits/3f4b2c4334ef19bc1c39aac3e7e31538b0eadbfc
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytapo/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytapo/default.nix b/pkgs/development/python-modules/pytapo/default.nix
index 1a8ee768fb65..7396f7d95a57 100644
--- a/pkgs/development/python-modules/pytapo/default.nix
+++ b/pkgs/development/python-modules/pytapo/default.nix
@@ -5,22 +5,24 @@
 # propagates
 , pycryptodome
 , requests
+, rtp
 , urllib3
 }:
 
 buildPythonPackage rec {
   pname = "pytapo";
-  version = "2.9.2";
+  version = "3.1.6";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LW14uDQBqIVsigOzO0bNTpjY7Fk0IWAeDMPEuWM/nOo=";
+    hash = "sha256-SV9jj4N+6ggvYTz96iAiI4T7GikgGpDzFo4gIOYETU0=";
   };
 
   propagatedBuildInputs = [
     pycryptodome
     requests
+    rtp
     urllib3
   ];
 
@@ -34,7 +36,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for communication with Tapo Cameras ";
     homepage = "https://github.com/JurajNyiri/pytapo";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fleaz ];
   };
 }
