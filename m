From: "Rehno Lindeque" <rehno.lindeque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wip on check inputs
Date: Mon, 06 Mar 2023 17:00:37 +0000
Message-ID: <219854.patch.54d248e78069@nixpkgs.nixlore.dev>
In-Reply-To: <219854@nixpkgs.nixlore.dev>
References: <219854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219854/commits/54d248e780698cb5d8ab5d2b60a79380897d4554
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kornia/default.nix         | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/kornia/default.nix b/pkgs/development/python-modules/kornia/default.nix
index a53802a42d53..e313328216e7 100644
--- a/pkgs/development/python-modules/kornia/default.nix
+++ b/pkgs/development/python-modules/kornia/default.nix
@@ -1,18 +1,26 @@
 { buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , lib
+
+# propagated build inputs
 , packaging
-, pytestCheckHook
 , pytorch
+
+# check inputs
+, pytestCheckHook
+, opencv3
+, scipy
 }:
 
 buildPythonPackage rec {
   pname = "kornia";
   version = "0.6.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-f/V8kxVRoaFGWqrB+mhCoqrWUPUaD5v2zwsPfW5ftZw=";
+  src = fetchFromGitHub {
+    owner = "kornia";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-SWSVGwc6jet5p8Pm3Cz1DR70bhnZDMIwJzFAliOgjoA";
   };
 
   postPatch = ''
@@ -22,6 +30,8 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
+    opencv3
+    scipy
   ];
 
   propagatedBuildInputs = [
