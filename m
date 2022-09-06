From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.numba-scipy: fix build
Date: Tue, 06 Sep 2022 21:54:13 +0000
Message-ID: <190064.patch.9f8ee9cffee5@nixpkgs.nixlore.dev>
In-Reply-To: <190064@nixpkgs.nixlore.dev>
References: <190064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190064/commits/9f8ee9cffee589eb038c04c391cc505452fdb003
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by a stall substitute
---
 pkgs/development/python-modules/numba-scipy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numba-scipy/default.nix b/pkgs/development/python-modules/numba-scipy/default.nix
index cd01bce1d135..f67d0be92270 100644
--- a/pkgs/development/python-modules/numba-scipy/default.nix
+++ b/pkgs/development/python-modules/numba-scipy/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   postPatch = ''
     # https://github.com/numba/numba-scipy/pull/76
     substituteInPlace setup.py \
-      --replace "scipy>=0.16,<=1.6.2" "scipy>=0.16"
+      --replace "scipy>=0.16,<=1.7.3" "scipy>=0.16"
   '';
 
   checkInputs = [
