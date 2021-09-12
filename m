From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mizani: patch out pytest-cov and run nixpkgs-fmt
Date: Sun, 12 Sep 2021 01:08:56 +0000
Message-ID: <137458.patch.7dae4c8f28e2@nixpkgs.nixlore.dev>
In-Reply-To: <137458@nixpkgs.nixlore.dev>
References: <137458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137458/commits/7dae4c8f28e2616823a6edd826e47128afa526f3
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mizani/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 25dde0ec6949..b7561dd4faae 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -4,7 +4,6 @@
 , matplotlib
 , palettable
 , pandas
-, pytest-cov
 , pytestCheckHook
 }:
 
@@ -19,14 +18,19 @@ buildPythonPackage rec {
     sha256 = "04r53dp5jbklv8l9ncgc5wiq0gx25y73h65gmmbbfkxwgsl3w78l";
   };
 
+  # Patch out the pytest coverage checking.
+  patchPhase = ''
+    substituteInPlace pytest.ini --replace " --cov=mizani --cov-report=xml" ""
+  '';
+
   propagatedBuildInputs = [ matplotlib palettable pandas ];
 
-  checkInputs = [ pytest-cov pytestCheckHook ];
+  checkInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Scales for Python";
-    homepage    = "https://github.com/has2k1/mizani";
-    license     = licenses.bsd3;
+    homepage = "https://github.com/has2k1/mizani";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ samuela ];
   };
 }
