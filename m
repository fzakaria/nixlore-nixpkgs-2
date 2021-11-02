From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blspy: unbreak
Date: Tue, 02 Nov 2021 11:24:05 +0000
Message-ID: <144230.patch.a956e7bda4ee@nixpkgs.nixlore.dev>
In-Reply-To: <144230@nixpkgs.nixlore.dev>
References: <144230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144230/commits/a956e7bda4ee01e91cc84bd1257aa493b258ac0a
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blspy/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/blspy/default.nix b/pkgs/development/python-modules/blspy/default.nix
index 1c5363ed7afe..72ba6c38f847 100644
--- a/pkgs/development/python-modules/blspy/default.nix
+++ b/pkgs/development/python-modules/blspy/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , fetchFromGitHub
+, fetchpatch
 , setuptools-scm
 , substituteAll
 , cmake
@@ -40,6 +41,12 @@ buildPythonPackage rec {
         fetchSubmodules = true;
       };
     })
+
+    # avoid dynamic linking error at import time
+    (fetchpatch {
+      url = "https://github.com/Chia-Network/bls-signatures/pull/287/commits/797241e9dae1c164c862cbdb38c865d4b124a601.patch";
+      sha256 = "sha256-tlc4aA75gUxt5OaSNZqIlO//PXjmddVgVLYuVEFNmkE=";
+    })
   ];
 
   nativeBuildInputs = [ cmake setuptools-scm ];
