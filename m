From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] itypes: use pytestCheckHook
Date: Sat, 16 Sep 2023 20:30:03 +0000
Message-ID: <255530.patch.a91ee15687cd@nixpkgs.nixlore.dev>
In-Reply-To: <255530@nixpkgs.nixlore.dev>
References: <255530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255530/commits/a91ee15687cddb5e89f4ec4f0149afcb8c97c338
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/itypes/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/itypes/default.nix b/pkgs/development/python-modules/itypes/default.nix
index 14f021439788..4137eddce8f7 100644
--- a/pkgs/development/python-modules/itypes/default.nix
+++ b/pkgs/development/python-modules/itypes/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  pytest,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -16,11 +16,9 @@ buildPythonPackage rec {
     sha256 = "1ljhjp9pacbrv2phs58vppz1dlxix01p98kfhyclvbml6dgjcr52";
   };
 
-  nativeCheckInputs = [ pytest ];
-  checkPhase = ''
-    mv itypes.py itypes.py.hidden
-    pytest tests.py
-  '';
+  pytestFlagsArray = [ "tests.py" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Simple immutable types for python";
