From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.decli: 0.5.2 -> 0.6.1
Date: Mon, 19 Jun 2023 05:56:31 +0000
Message-ID: <238521.patch.9d91b7adb024@nixpkgs.nixlore.dev>
In-Reply-To: <238521@nixpkgs.nixlore.dev>
References: <238521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238521/commits/9d91b7adb024803655809eab90ad3a1d1ed5c1e2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/decli/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/decli/default.nix b/pkgs/development/python-modules/decli/default.nix
index 2926d2d10287..63830ec0a068 100644
--- a/pkgs/development/python-modules/decli/default.nix
+++ b/pkgs/development/python-modules/decli/default.nix
@@ -1,17 +1,21 @@
 { buildPythonPackage
 , lib
 , fetchPypi
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "decli";
-  version = "0.5.2";
+  version = "0.6.1";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8s3lUDSnXIGcYwx2VahExhLyWYxCwhKZFgRl32rUY60=";
+    hash = "sha256-7YjMuUdwHo5VCbeUX9pW4VDirHSmnyXUeshe8wqwwPA=";
   };
 
+  nativeBuildInputs = [ setuptools ];
+
   pythonImportsCheck = [ "decli" ];
 
   meta = with lib; {
