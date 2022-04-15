From: "LeixB" <abone9999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grip: 4.5.2 -> 4.6.1
Date: Fri, 15 Apr 2022 10:47:07 +0000
Message-ID: <168779.patch.821f91080449@nixpkgs.nixlore.dev>
In-Reply-To: <168779@nixpkgs.nixlore.dev>
References: <168779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168779/commits/821f9108044912fae03a0ff3aa48cc18ff4d66b4
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grip/default.nix           | 28 ++++++++-----------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/grip/default.nix b/pkgs/development/python-modules/grip/default.nix
index dafa692493e3..bccc527c01cb 100644
--- a/pkgs/development/python-modules/grip/default.nix
+++ b/pkgs/development/python-modules/grip/default.nix
@@ -1,45 +1,41 @@
 { lib
 , fetchFromGitHub
-, fetchpatch
 # Python bits:
 , buildPythonPackage
 , pytest
 , responses
+, flake8
 , docopt
 , flask
 , markdown
 , path-and-address
 , pygments
 , requests
-, tabulate
+, werkzeug
 }:
 
 buildPythonPackage rec {
   pname = "grip";
-  version = "4.5.2";
+  version = "4.6.1";
 
   src = fetchFromGitHub {
     owner = "joeyespo";
     repo = "grip";
     rev = "v${version}";
-    sha256 = "0hphplnyi903jx7ghfxplg1qlj2kpcav1frr2js7p45pbh5ib9rm";
+    sha256 = "0vhimd99zw7s1fihwr6yfij6ywahv9gdrfcf5qljvzh75mvzcwh8";
   };
 
-  patches = [
-    # Render "front matter", used in our RFC template and elsewhere
-    (fetchpatch {
-      url = "https://github.com/joeyespo/grip/pull/249.patch";
-      sha256 = "07za5iymfv647dfrvi6hhj54a96hgjyarys51zbi08c51shqyzpg";
-    })
-  ];
+  checkInputs = [ pytest responses flake8 ];
 
-  checkInputs = [ pytest responses ];
-
-  propagatedBuildInputs = [ docopt flask markdown path-and-address pygments requests tabulate ];
+  propagatedBuildInputs = [ docopt flask markdown path-and-address pygments requests werkzeug ];
 
   checkPhase = ''
-      export PATH="$PATH:$out/bin"
-      py.test -xm "not assumption"
+    runHook preCheck
+
+    export PATH="$PATH:$out/bin"
+    py.test -xm "not assumption"
+
+    runHook postCheck
   '';
 
   meta = with lib; {
