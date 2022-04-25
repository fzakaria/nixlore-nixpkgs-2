From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bikeshed: use setuptoolsDepsVersionsHook
Date: Mon, 25 Apr 2022 23:38:52 +0000
Message-ID: <170346.patch.68db68ce0d05@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346/commits/68db68ce0d05a3994b521ff133e5a31e6f39b36a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bikeshed/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
index 330235b80d73..dcd39a4a5237 100644
--- a/pkgs/applications/misc/bikeshed/default.nix
+++ b/pkgs/applications/misc/bikeshed/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonApplication
 , fetchPypi
+, setuptoolsDepsVersionsHook
 # build inputs
 , aiofiles
 , aiohttp
@@ -29,12 +30,10 @@ buildPythonApplication rec {
     sha256 = "sha256-vJW4yNbKCZraJ5vx8FheNsBl+zObGoLFgAVqoU0p9QQ=";
   };
 
-  # Relax requirements from "==" to ">="
+  nativeBuildInputs = [ setuptoolsDepsVersionsHook ];
+
   # https://github.com/tabatkins/bikeshed/issues/2178
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "==" ">="
-  '';
+  relaxPythonDeps = true;
 
   propagatedBuildInputs = [
     aiofiles
