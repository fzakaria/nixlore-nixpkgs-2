From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.email_validator: 1.1.3 -> 1.2.0
Date: Thu, 28 Apr 2022 22:35:06 +0000
Message-ID: <170823.patch.2e7b8fc639a5@nixpkgs.nixlore.dev>
In-Reply-To: <170823@nixpkgs.nixlore.dev>
References: <170823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170823/commits/2e7b8fc639a52262d2e64c10f8ac3cf230b1ef98
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/email-validator/default.nix     | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/email-validator/default.nix b/pkgs/development/python-modules/email-validator/default.nix
index b6112bb87dcc..87825f0f6d4f 100644
--- a/pkgs/development/python-modules/email-validator/default.nix
+++ b/pkgs/development/python-modules/email-validator/default.nix
@@ -4,17 +4,21 @@
 , dnspython
 , idna
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "email-validator";
-  version = "1.1.3";
+  version = "1.2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "JoshData";
     repo = "python-${pname}";
     rev = "v${version}";
-    sha256 = "19n6p75m96kwg38bpfsa7ksj26aki02p5pr5f36q8wv3af84s61c";
+    sha256 = "sha256-2rwTQWYz49ONRZc0UK1VpnheSlux29nz6K3jBEbMw6w=";
   };
 
   propagatedBuildInputs = [
@@ -45,9 +49,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "A robust email syntax and deliverability validation library for Python 2.x/3.x.";
-    homepage    = "https://github.com/JoshData/python-email-validator";
-    license     = licenses.cc0;
+    homepage = "https://github.com/JoshData/python-email-validator";
+    license = licenses.cc0;
     maintainers = with maintainers; [ siddharthist ];
-    platforms   = platforms.unix;
+    platforms = platforms.unix;
   };
 }
