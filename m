From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qcad: use mkDerivation instead of mkDerivationWith
Date: Sat, 01 Jan 2022 14:17:17 +0000
Message-ID: <153073.patch.24e93afb05bc@nixpkgs.nixlore.dev>
In-Reply-To: <153073@nixpkgs.nixlore.dev>
References: <153073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153073/commits/24e93afb05bcf9ddbae1babeef13c0ff34d72f14
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qcad/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
index 8e19a311fce3..ae70c0b7a67f 100644
--- a/pkgs/applications/misc/qcad/default.nix
+++ b/pkgs/applications/misc/qcad/default.nix
@@ -1,7 +1,7 @@
 { boost
 , fetchFromGitHub
 , libGLU
-, mkDerivationWith
+, mkDerivation
 , muparser
 , pkg-config
 , qtbase
@@ -11,11 +11,10 @@
 , qtxmlpatterns
 , qttools
 , lib
-, stdenv
 , installShellFiles
 }:
 
-mkDerivationWith stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "qcad";
   version = "3.26.4.10";
 
