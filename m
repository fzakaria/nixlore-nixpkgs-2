From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jaxtyping: 0.2.20 -> 0.2.21
Date: Fri, 18 Aug 2023 07:26:51 +0000
Message-ID: <249891.patch.df40e12f2dd0@nixpkgs.nixlore.dev>
In-Reply-To: <249891@nixpkgs.nixlore.dev>
References: <249891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249891/commits/df40e12f2dd0ff467e742e7f674d944821d95a98
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/jaxtyping/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index 42071885eb60..7f94da78ba31 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -14,16 +14,16 @@
 }:
 
 let
-  jaxtyping = buildPythonPackage rec {
+  self = buildPythonPackage rec {
     pname = "jaxtyping";
-    version = "0.2.20";
+    version = "0.2.21";
     format = "pyproject";
 
     src = fetchFromGitHub {
       owner = "google";
-      repo = pname;
+      repo = "jaxtyping";
       rev = "refs/tags/v${version}";
-      hash = "sha256-q/KQGV7I7w5p7VP8C9BDUHfPsuCMf2v304qiH+XCzyU=";
+      hash = "sha256-BacfFcrzXeS6LemU7P6oCZJGB/Zzq09kEPuz2rTIyfI=";
     };
 
     nativeBuildInputs = [
@@ -49,7 +49,7 @@ let
 
     # Enable tests via passthru to avoid cyclic dependency with equinox.
     passthru.tests = {
-      check = jaxtyping.overridePythonAttrs { doCheck = true; };
+      check = self.overridePythonAttrs { doCheck = true; };
     };
 
     pythonImportsCheck = [ "jaxtyping" ];
@@ -61,4 +61,4 @@ let
       maintainers = with maintainers; [ GaetanLepage ];
     };
   };
- in jaxtyping
+ in self
