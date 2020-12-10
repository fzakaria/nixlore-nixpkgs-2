From: "Daniel Edgecumbe" <git@esotericnonsense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomysql: fix patch to dependencies
Date: Thu, 10 Dec 2020 14:59:28 +0000
Message-ID: <106561.patch.727ae7488477@nixpkgs.nixlore.dev>
In-Reply-To: <106561@nixpkgs.nixlore.dev>
References: <106561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106561/commits/727ae7488477f1a7b99db156d496f722baa10c08
X-GitHub-Login: esotericnonsense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build was failing as upstream changed their pinning
---
 pkgs/development/python-modules/aiomysql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiomysql/default.nix b/pkgs/development/python-modules/aiomysql/default.nix
index 4de8eaba3d8f..803f642406c8 100644
--- a/pkgs/development/python-modules/aiomysql/default.nix
+++ b/pkgs/development/python-modules/aiomysql/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "PyMySQL>=0.9,<=0.9.2" "PyMySQL"
+      --replace "PyMySQL>=0.9,<=0.9.3" "PyMySQL"
   '';
 
   checkPhase = ''
