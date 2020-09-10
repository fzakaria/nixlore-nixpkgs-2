From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.hiredis: fix tests
Date: Thu, 10 Sep 2020 23:40:00 +0000
Message-ID: <97720.patch.e6012dadc7bf@nixpkgs.nixlore.dev>
In-Reply-To: <97720@nixpkgs.nixlore.dev>
References: <97720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97720/commits/e6012dadc7bfbeb28e7a0136a2f82767977878c7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just requires the source-directory-hiding trick

(cherry picked from commit 483fa86c3695ab411d914cdedfe8cbcd82e18865)
---
 pkgs/development/python-modules/hiredis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hiredis/default.nix b/pkgs/development/python-modules/hiredis/default.nix
index eaeb45627b1f..891c79f1b7b8 100644
--- a/pkgs/development/python-modules/hiredis/default.nix
+++ b/pkgs/development/python-modules/hiredis/default.nix
@@ -16,8 +16,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ redis ];
 
   checkPhase = ''
+    mv hiredis _hiredis
     ${python.interpreter} test.py
   '';
+  pythonImportsCheck = [ "hiredis" ];
 
   meta = with stdenv.lib; {
     description = "Wraps protocol parsing code in hiredis, speeds up parsing of multi bulk replies";
