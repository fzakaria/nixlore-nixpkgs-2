From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.httpcore: 0.14.3 -> 0.14.6
Date: Thu, 03 Feb 2022 14:56:53 +0000
Message-ID: <157996.patch.dd4507093fa8@nixpkgs.nixlore.dev>
In-Reply-To: <157996@nixpkgs.nixlore.dev>
References: <157996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157996/commits/dd4507093fa8a05fdd4f6e5f569b516a19995184
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpcore/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore/default.nix b/pkgs/development/python-modules/httpcore/default.nix
index 79d979b10a97..9582145e362f 100644
--- a/pkgs/development/python-modules/httpcore/default.nix
+++ b/pkgs/development/python-modules/httpcore/default.nix
@@ -11,7 +11,9 @@
 , pytestCheckHook
 , pytest-cov
 , pytest-httpbin
+, pytest-trio
 , sniffio
+, socksio
 , trio
 , trustme
 , uvicorn
@@ -19,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "httpcore";
-  version = "0.14.4";
+  version = "0.14.6";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "encode";
     repo = pname;
     rev = version;
-    sha256 = "19zsg8ijw0s1722ka67mjxx5z07lx9jq36z97l1fa6z1129wq240";
+    sha256 = "sha256-eqUkzK6UNpu8/mOmy4o53z3q/05m7t0bWtpeDfAHuJU=";
   };
 
   propagatedBuildInputs = [
@@ -35,6 +37,7 @@ buildPythonPackage rec {
     h11
     h2
     sniffio
+    socksio
   ];
 
   checkInputs = [
@@ -43,6 +46,7 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-cov
     pytest-httpbin
+    pytest-trio
     trio
     trustme
     uvicorn
