From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twspace-dl: 2022.6.6.1 -> 2023.1.22.1
Date: Sun, 22 Jan 2023 13:37:17 +0000
Message-ID: <212109.patch.f19e1ef4863e@nixpkgs.nixlore.dev>
In-Reply-To: <212109@nixpkgs.nixlore.dev>
References: <212109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212109/commits/f19e1ef4863e36ed29af3111c09d8669b29c18d8
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/HoloArchivists/twspace-dl/releases/tag/2023.1.22.0
---
 pkgs/tools/misc/twspace-dl/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/twspace-dl/default.nix b/pkgs/tools/misc/twspace-dl/default.nix
index e1a3f06b2e99..f2451dc06a21 100644
--- a/pkgs/tools/misc/twspace-dl/default.nix
+++ b/pkgs/tools/misc/twspace-dl/default.nix
@@ -2,15 +2,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "twspace-dl";
-  version = "2022.6.6.1";
+  version = "2023.1.22.1";
 
-  format = "setuptools";
+  format = "pyproject";
 
   src = python3Packages.fetchPypi {
-    inherit pname version;
-    sha256 = "47622f306f2601185b00d6ef24f821810adcc581b7361c423eec979263725afc";
+    inherit version;
+    pname = "twspace_dl";
+    sha256 = "050e78b4583374351c288114e3b01ab34b0b19ad2d4971d15c5519521cf3f2f4";
   };
 
+  nativeBuildInputs = with python3Packages; [ poetry-core ];
+
   propagatedBuildInputs = with python3Packages; [
     requests
   ];
