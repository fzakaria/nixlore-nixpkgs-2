From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.brotlicffi: fix for python < 3.6 the same way the upstream does
Date: Fri, 29 Oct 2021 21:57:05 +0000
Message-ID: <143758.patch.c32b122ca8eb@nixpkgs.nixlore.dev>
In-Reply-To: <143758@nixpkgs.nixlore.dev>
References: <143758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143758/commits/c32b122ca8eb2bd3464e1dfb16d5645bb0a36052
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brotlicffi/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 06cb2bf75805..fbaec2fd017d 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -4,12 +4,12 @@
 , pythonOlder
 , cffi
 , brotli
+, enum34
 }:
 
 buildPythonPackage rec {
   pname = "brotlicffi";
   version = "1.0.9.2";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "python-hyper";
@@ -24,6 +24,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     cffi
+  ] ++ lib.optionals (pythonOlder "3.4") [
+    enum34
   ];
 
   preBuild = ''
