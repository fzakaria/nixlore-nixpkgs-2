From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python310Packages.click: fix compat with pytest>=7.3.0
Date: Wed, 17 May 2023 15:42:56 +0000
Message-ID: <232451.patch.f3166d213c73@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451/commits/f3166d213c7390c94aedffb3639463cbd442eacd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index bb86932a709e..1674a7583c5d 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, fetchpatch
 , importlib-metadata
 , pytestCheckHook
 
@@ -23,6 +24,15 @@ buildPythonPackage rec {
     hash = "sha256-doLcivswKXABZ0V16gDRgU2AjWo2r0Fagr1IHTe6e44=";
   };
 
+  patches = [
+    (fetchpatch {
+      # pytest 7.3.0 compat
+      name = "click-pytest-7.3.0-compat.patch";
+      url = "https://github.com/pallets/click/commit/0f5fbb7e4d893945b4c07cfe4f81cd82fb2900ed.patch";
+      hash = "sha256-Xgkrn81K9Qzz1T3lfGHCm6rIl/omG+DhmCa6jj7cauw=";
+    })
+  ];
+
   propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ];
