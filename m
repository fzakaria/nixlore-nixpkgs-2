From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.aioresponses: don't depend on asynctest
Date: Mon, 13 Feb 2023 19:25:04 +0000
Message-ID: <216208.patch.e90acad35f33@nixpkgs.nixlore.dev>
In-Reply-To: <216208@nixpkgs.nixlore.dev>
References: <216208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216208/commits/e90acad35f33b883b6627ec28998fe883e303b02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't needed for Python >= 3.8.
---
 pkgs/development/python-modules/aioresponses/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index a5936a6a9b0f..ba7f7274271e 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -1,6 +1,5 @@
 { lib
 , aiohttp
-, asynctest
 , buildPythonPackage
 , ddt
 , fetchPypi
@@ -32,7 +31,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    asynctest
     ddt
     pytestCheckHook
   ];
