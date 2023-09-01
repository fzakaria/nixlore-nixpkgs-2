From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.argon2-cffi: remove Python 2 dependencies
Date: Fri, 01 Sep 2023 19:30:06 +0000
Message-ID: <252834.patch.cfce6560db86@nixpkgs.nixlore.dev>
In-Reply-To: <252834@nixpkgs.nixlore.dev>
References: <252834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252834/commits/cfce6560db86b1690477b8e769084ceab55c0d66
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove six and enum34 dependencies that are no longer needed because
argon2-cffi doesn't support Python 2.

Also, remove the wheel test dependency, which doesn't appear to be
required anymore.
---
 .../python-modules/argon2-cffi/default.nix            | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/argon2-cffi/default.nix b/pkgs/development/python-modules/argon2-cffi/default.nix
index 9d59b5fbad659..d3c1d28ae7e55 100644
--- a/pkgs/development/python-modules/argon2-cffi/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi/default.nix
@@ -1,12 +1,8 @@
-{ six
-, enum34
-, hypothesis
+{ hypothesis
 , pytest
-, wheel
 , buildPythonPackage
 , fetchPypi
 , flit-core
-, isPy3k
 , lib
 , stdenv
 , argon2-cffi-bindings
@@ -26,10 +22,9 @@ buildPythonPackage rec {
     flit-core
   ];
 
-  propagatedBuildInputs = [ six argon2-cffi-bindings ]
-    ++ lib.optional (!isPy3k) enum34;
+  propagatedBuildInputs = [ argon2-cffi-bindings ];
 
-  nativeCheckInputs = [ hypothesis pytest wheel ];
+  nativeCheckInputs = [ hypothesis pytest ];
   checkPhase = ''
     pytest tests
   '';
