From: "Austin Butler" <austinabutler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.poetry-core: 1.0.0a9 -> 1.0.0
Date: Mon, 12 Oct 2020 21:50:59 +0000
Message-ID: <100365.patch.16be5d8a1883@nixpkgs.nixlore.dev>
In-Reply-To: <100365@nixpkgs.nixlore.dev>
References: <100365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100365/commits/16be5d8a1883dc74a8546ef4a9c734b5e21c4d25
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b7914fc9b5ade159f46eabc1181f28f33f50049)
---
 .../python-modules/poetry-core/default.nix           | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index fb4ff8b2d8a2..6f96a611168c 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -13,22 +13,16 @@
 
 buildPythonPackage rec {
   pname = "poetry-core";
-  version = "1.0.0a9";
+  version = "1.0.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = pname;
     rev = version;
-    sha256 = "1ln47x1bc1yvhdfwfnkqx4d2j7988a59v8vmcriw14whfgzfki75";
+    sha256 = "02pqkwzbg43xz2zsw8q7m0sfkj8wbw07in83gy0bk0znhljhp0vw";
   };
 
-  # avoid mass-rebuild of python packages
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "^1.7.0" "^1.6.0"
-  '';
-
   nativeBuildInputs = [
     intreehooks
   ];
@@ -50,7 +44,7 @@ buildPythonPackage rec {
   ];
 
   # requires git history to work correctly
-  disabledTests = [ "default_with_excluded_data" ];
+  disabledTests = [ "default_with_excluded_data" "default_src_with_excluded_data" ];
 
   pythonImportsCheck = [ "poetry.core" ];
 
