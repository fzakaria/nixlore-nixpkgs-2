From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.numexpr: make checkPhase respect {pre,post}Check
Date: Thu, 17 Aug 2023 18:33:23 +0000
Message-ID: <249791.patch.be4db05b92c7@nixpkgs.nixlore.dev>
In-Reply-To: <249791@nixpkgs.nixlore.dev>
References: <249791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249791/commits/be4db05b92c70574aa6035977c22594b969a919a
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numexpr/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/numexpr/default.nix b/pkgs/development/python-modules/numexpr/default.nix
index f73e5860cafe..6155682bbfac 100644
--- a/pkgs/development/python-modules/numexpr/default.nix
+++ b/pkgs/development/python-modules/numexpr/default.nix
@@ -34,10 +34,12 @@ buildPythonPackage rec {
   '';
 
   checkPhase = ''
+    runHook preCheck
+
     runtest="$(pwd)/numexpr/tests/test_numexpr.py"
-    pushd "$out"
-    ${python.interpreter} "$runtest"
-    popd
+    (cd "$out" && ${python.interpreter} "$runtest")
+
+    runHook postCheck
   '';
 
   pythonImportsCheck = [
