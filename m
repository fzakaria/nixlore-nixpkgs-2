From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sure: disable test on python 3.11 or later
Date: Thu, 19 Jan 2023 07:25:29 +0000
Message-ID: <211537.patch.1f5ce9e0b090@nixpkgs.nixlore.dev>
In-Reply-To: <211537@nixpkgs.nixlore.dev>
References: <211537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211537/commits/1f5ce9e0b09026f2d88f550bcdbbe119be71d4b5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `rednose`, the check input, does not support python 3.11
---
 pkgs/development/python-modules/sure/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sure/default.nix b/pkgs/development/python-modules/sure/default.nix
index 84cc78e8a4a8..7e142898f624 100644
--- a/pkgs/development/python-modules/sure/default.nix
+++ b/pkgs/development/python-modules/sure/default.nix
@@ -5,6 +5,7 @@
 , six
 , mock
 , isPyPy
+, pythonOlder
 , fetchpatch
 }:
 
@@ -26,8 +27,9 @@ buildPythonPackage rec {
     })
   ];
 
-  buildInputs = [ rednose ];
   propagatedBuildInputs = [ six mock ];
+  checkInputs = [ rednose ];
+  doCheck = pythonOlder "3.11";
 
   meta = with lib; {
     description = "Utility belt for automated testing";
