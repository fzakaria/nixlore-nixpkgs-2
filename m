From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pytorch-lightning: 1.5.10 -> 1.6.3
Date: Tue, 10 May 2022 07:39:18 +0000
Message-ID: <172300.patch.4c5412135318@nixpkgs.nixlore.dev>
In-Reply-To: <172300@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300/commits/4c5412135318bbc7411e264ef5302b33d3d2f031
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-lightning/default.nix         | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
index 4e32226fe79a..0b562f4b5a26 100644
--- a/pkgs/development/python-modules/pytorch-lightning/default.nix
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pytorch-lightning";
-  version = "1.5.10";
+  version = "1.6.3";
 
   disabled = isPy27;
 
@@ -22,14 +22,9 @@ buildPythonPackage rec {
     owner = "PyTorchLightning";
     repo = pname;
     rev = version;
-    sha256 = "sha256-GP6/VZuRv8dS5wKQW7RbtOSa2vV9Af2Jp+ioEW3bIgc=";
+    hash = "sha256-MEUFrj84y5lQfwbC9s9fJNOKo+Djeh+E/eDc8KeX7V4=";
   };
 
-  postPatch = ''
-    sed -i '/setuptools==/d' requirements.txt
-    sed -i 's/pyDeprecate==/pyDeprecate>=/' requirements.txt
-  '';
-
   propagatedBuildInputs = [
     packaging
     future
