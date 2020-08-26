From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pythonPackages.xpybutil: disable python2
Date: Wed, 26 Aug 2020 07:25:00 +0000
Message-ID: <96342.patch.90d5df174aa9@nixpkgs.nixlore.dev>
In-Reply-To: <96342@nixpkgs.nixlore.dev>
References: <96342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96342/commits/90d5df174aa9aa9ddad784c36c23f3238b7b1a3e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xpybutil/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index 60c96582ea64..07cfc96e7fdd 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, xcffib, pillow }:
+{ lib, buildPythonPackage, fetchFromGitHub, xcffib, pillow, nose }:
 
 buildPythonPackage rec {
   pname = "xpybutil";
@@ -15,6 +15,8 @@ buildPythonPackage rec {
   # pillow is a dependency in image.py which is not listed in setup.py
   propagatedBuildInputs = [ xcffib pillow ];
 
+  checkInputs = [ nose ];
+
   meta = with lib; {
     homepage = "https://github.com/BurntSushi/xpybutil";
     description = "An incomplete xcb-util port plus some extras";
