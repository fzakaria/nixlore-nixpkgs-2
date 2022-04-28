From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrevolve: fix lack of numpy propagated input
Date: Thu, 28 Apr 2022 14:48:38 +0000
Message-ID: <170785.patch.a1f7ae24aec1@nixpkgs.nixlore.dev>
In-Reply-To: <170785@nixpkgs.nixlore.dev>
References: <170785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170785/commits/a1f7ae24aec1a5c9798c90ba4b6159368cc03d5a
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrevolve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
index 418d30a810c4..74fdc68c07e8 100644
--- a/pkgs/development/python-modules/pyrevolve/default.nix
+++ b/pkgs/development/python-modules/pyrevolve/default.nix
@@ -20,9 +20,9 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ versioneer cython ];
-  propagatedBuildInputs = [ contexttimer ];
+  propagatedBuildInputs = [ contexttimer numpy ];
 
-  checkInputs = [ pytest numpy ];
+  checkInputs = [ pytest ];
   # Using approach bellow bcs the tests fail with the pytestCheckHook, throwing the following error
   # ImportError: cannot import name 'crevolve' from partially initialized module 'pyrevolve'
   # (most likely due to a circular import)
