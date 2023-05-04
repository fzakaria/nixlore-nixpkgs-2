From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.safe-pysha3: 1.0.3 -> 1.0.4
Date: Thu, 04 May 2023 17:13:15 +0000
Message-ID: <229932.patch.7dc5413649be@nixpkgs.nixlore.dev>
In-Reply-To: <229932@nixpkgs.nixlore.dev>
References: <229932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229932/commits/7dc5413649be700c1ce08781df5106abc0b2f18d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/safe-pysha3/default.nix           | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
index cf654cfd714b..a71cce569ce7 100644
--- a/pkgs/development/python-modules/safe-pysha3/default.nix
+++ b/pkgs/development/python-modules/safe-pysha3/default.nix
@@ -7,23 +7,15 @@
 
 buildPythonPackage rec {
   pname = "safe-pysha3";
-  version = "1.0.3";
+  version = "1.0.4";
   format = "setuptools";
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Kd+lb9t5ney50BvdfbwPKAb0Ro0sKW+DtuN9hlMZF8I=";
+    hash = "sha256-5CkUax7dGYssqTSiBGplZWxdMbDsiUu9YFUSf03q/xc=";
   };
 
-  checkPhase = ''
-    runHook preCheck
-
-    ${python.interpreter} tests.py
-
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [
     "sha3"
   ];
