From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger: fix Python 3.10 module build
Date: Wed, 01 Jun 2022 06:21:48 +0000
Message-ID: <175697.patch.b25331cdabaa@nixpkgs.nixlore.dev>
In-Reply-To: <175697@nixpkgs.nixlore.dev>
References: <175697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175697/commits/b25331cdabaaa9b48a303e7e34c653ce52414258
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current default boost (1.77) doesn’t work with Python 3.10, so use
1.79 instead.

(cherry picked from commit d4964be44cb430760b266f5df34a185f2920e80e)
---
 pkgs/applications/office/ledger/default.nix | 1 -
 pkgs/top-level/python-packages.nix          | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
index 52e756f5b645..d4b4bde7b10b 100644
--- a/pkgs/applications/office/ledger/default.nix
+++ b/pkgs/applications/office/ledger/default.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
     homepage = "https://ledger-cli.org/";
     description = "A double-entry accounting system with a command-line reporting interface";
     license = licenses.bsd3;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19f386ca52f3..2dec07bc39ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4731,6 +4731,7 @@ in {
 
   ledger = (toPythonModule (pkgs.ledger.override {
     usePython = true;
+    boost = pkgs.boost179; # Current default boost (1.77) doesn’t work with Python 3.10.
     python3 = python;
   })).py;
 
