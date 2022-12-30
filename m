From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gay: 1.2.8 -> 1.2.9
Date: Fri, 30 Dec 2022 21:34:15 +0000
Message-ID: <208411.patch.170cf11b98cf@nixpkgs.nixlore.dev>
In-Reply-To: <208411@nixpkgs.nixlore.dev>
References: <208411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208411/commits/170cf11b98cf18eb36302dc4098d411d6b375beb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gay/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
index 471ac86afcb7..034dc7af7979 100644
--- a/pkgs/tools/misc/gay/default.nix
+++ b/pkgs/tools/misc/gay/default.nix
@@ -1,21 +1,20 @@
-{ lib, python3Packages }:
+{ lib,
+  python3,
+}:
 
-python3Packages.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "gay";
-  version = "1.2.8";
+  version = "1.2.9";
 
-  src = python3Packages.fetchPypi {
+  src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-/4IHqAoJthKvNyKqUgnGOQkgbC0aBEZ+x6dmKWUHXh0=";
+    hash = "sha256-x+RVVgQvJwV5j7DLYS7AnXb4OMJ4v+l0awUuonQIgzY=";
   };
 
   meta = with lib; {
-    description = "Colour your text / terminal to be more gay";
-    longDescription = ''
-      Applies pride flag colors to text, ala lolcat or displays a pride flag.
-    '';
     homepage = "https://github.com/ms-jpq/gay";
-    maintainers = with maintainers; [ CodeLongAndProsper90 ];
+    description = "Colour your text / terminal to be more gay";
     license = licenses.mit;
+    maintainers = with maintainers; [ AndersonTorres CodeLongAndProsper90 ];
   };
 }
