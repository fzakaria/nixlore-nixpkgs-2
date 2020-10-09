From: "Greg Hale" <ImAlsoGreg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/onnxconverter-common/default.nix
Date: Fri, 09 Oct 2020 16:14:41 +0000
Message-ID: <100093.patch.1bb926141c48@nixpkgs.nixlore.dev>
In-Reply-To: <100093@nixpkgs.nixlore.dev>
References: <100093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100093/commits/1bb926141c48e2f7a8f9987747ccf233efe6336c
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 .../python-modules/onnxconverter-common/default.nix          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
index b0a623dbb62b..ad2dcad52660 100644
--- a/pkgs/development/python-modules/onnxconverter-common/default.nix
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -3,14 +3,15 @@
 buildPythonPackage rec {
   pname = "onnxconverter_common";
   version = "1.7.0";
-
-  propagatedBuildInputs = [ protobuf numpy requests onnx ];
   format = "wheel";
+  
   src = fetchPypi {
     inherit pname version;
     format = "wheel";
     sha256 = "1mgfxvcii4h6d7z2zbr5979aajhdblayfpaakm0vv9ka313i0dvd";
   };
+    
+  propagatedBuildInputs = [ protobuf numpy requests onnx ];
 
   meta = with lib; {
     homepage = "https://github.com/microsoft/onnxconverter-common/";
