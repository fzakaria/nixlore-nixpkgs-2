From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.softlayer: 5.8.4 -> 5.9.7
Date: Wed, 18 Aug 2021 16:38:11 +0000
Message-ID: <134674.patch.b3bf4ccae178@nixpkgs.nixlore.dev>
In-Reply-To: <134674@nixpkgs.nixlore.dev>
References: <134674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134674/commits/b3bf4ccae1785faa7757054b3720704cc6639c94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/softlayer/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index f0ec10fafb94..cdac300c573b 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -13,16 +13,17 @@
 , mock
 , sphinx
 , testtools
+, tkinter
 }:
 
 buildPythonPackage rec {
-  pname = "softlayer-python";
-  version = "5.8.4";
+  pname = "softlayer";
+  version = "5.9.7";
   disabled = isPy27;
 
   propagatedBuildInputs = [ ptable click requests prompt-toolkit pygments urllib3 ];
 
-  checkInputs = [ pytest pytest-cov mock sphinx testtools ];
+  checkInputs = [ pytest pytest-cov mock sphinx testtools tkinter ];
 
   checkPhase = ''
     pytest
@@ -32,7 +33,7 @@ buildPythonPackage rec {
     owner = "softlayer";
     repo = pname;
     rev = "v${version}";
-    sha256 = "10kzi7kvvifr21a46q2xqsibs0bx5ys22nfym0bg605ka37vcz88";
+    sha256 = "sha256-72ZKc8WlVPs7HISHaAcZKM+ZLbiPbsOJpaNPdvP0kH8=";
   };
 
   meta = with lib; {
