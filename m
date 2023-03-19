From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.httpx: relax httpcore version constraint
Date: Sun, 19 Mar 2023 21:31:32 +0000
Message-ID: <222088.patch.b7bd7e4c47e3@nixpkgs.nixlore.dev>
In-Reply-To: <222088@nixpkgs.nixlore.dev>
References: <222088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222088/commits/b7bd7e4c47e3d1f74dd005698d9ef149e26b8411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
index 90b11bbc5975..4543ff228fc7 100644
--- a/pkgs/development/python-modules/httpx/default.nix
+++ b/pkgs/development/python-modules/httpx/default.nix
@@ -41,6 +41,12 @@ buildPythonPackage rec {
     hash = "sha256-ZLRzkyoFbAY2Xs1ORWBqvc2gpKovg9wRs/RtAryOcVg=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"httpcore>=0.15.0,<0.17.0",' "" \
+      --replace "rfc3986[idna2008]>=1.3,<2" "rfc3986>=1.3"
+  '';
+
   nativeBuildInputs = [
     hatch-fancy-pypi-readme
     hatchling
@@ -87,11 +93,6 @@ buildPythonPackage rec {
     ++ passthru.optional-dependencies.brotli
     ++ passthru.optional-dependencies.socks;
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "rfc3986[idna2008]>=1.3,<2" "rfc3986>=1.3"
-  '';
-
   # testsuite wants to find installed packages for testing entrypoint
   preCheck = ''
     export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
