From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Check against isPy27 instead of pythonOlder "3.x"
Date: Fri, 22 May 2020 16:09:45 +0000
Message-ID: <88613.patch.118667420dc3@nixpkgs.nixlore.dev>
In-Reply-To: <88613@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613/commits/118667420dc3a3677a176fe00f3586e4f7ffda28
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index fee32dead859..df4c191bd547 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -3,6 +3,7 @@
 , lib
 , stdenv
 , pythonOlder
+, isPy27
 , appdirs
 , contextlib2
 , distlib
@@ -33,9 +34,9 @@ buildPythonPackage rec {
     distlib
     filelock
     six
-  ] ++ lib.optionals (pythonOlder "3.3") [
+  ] ++ lib.optionals isPy27 [
     contextlib2
-  ] ++ lib.optionals (pythonOlder "3.4" && !stdenv.hostPlatform.isWindows) [
+  ] ++ lib.optionals (isPy27 && !stdenv.hostPlatform.isWindows) [
     pathlib2
   ] ++ lib.optionals (pythonOlder "3.7") [
     importlib-resources
