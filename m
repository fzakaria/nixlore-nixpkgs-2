From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Fix build error because stdenv and stdenv.isWindows does not exist
Date: Fri, 22 May 2020 16:09:41 +0000
Message-ID: <88613.patch.2196b2d8dc68@nixpkgs.nixlore.dev>
In-Reply-To: <88613@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613/commits/2196b2d8dc68b695936bc4d890556f5d1aedd2d9
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on python2Packages at least
---
 pkgs/development/python-modules/virtualenv/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 61c60a15db37..09273cf01635 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , fetchPypi
 , lib
+, stdenv
 , pythonOlder
 , appdirs
 , contextlib2
@@ -34,7 +35,7 @@ buildPythonPackage rec {
     six
   ] ++ lib.optionals (pythonOlder "3.3") [
     contextlib2
-  ] ++ lib.optionals (pythonOlder "3.4" && !lib.stdenv.isWindows) [
+  ] ++ lib.optionals (pythonOlder "3.4" && !stdenv.isCygwin) [
     pathlib2
   ] ++ lib.optionals (pythonOlder "3.7") [
     importlib-resources
