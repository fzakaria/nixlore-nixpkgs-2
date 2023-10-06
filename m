From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tcllib: use fetchzip
Date: Fri, 06 Oct 2023 08:24:26 +0000
Message-ID: <259346.patch.ed73eb031fc3@nixpkgs.nixlore.dev>
In-Reply-To: <259346@nixpkgs.nixlore.dev>
References: <259346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259346/commits/ed73eb031fc3f0f370d7c613ba7bcb68812b9aac
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tcllib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tcllib/default.nix b/pkgs/development/libraries/tcllib/default.nix
index 0a90fb88c530..a5bfba8b0559 100644
--- a/pkgs/development/libraries/tcllib/default.nix
+++ b/pkgs/development/libraries/tcllib/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchurl
+, fetchzip
 , tcl
 , critcl
 , withCritcl ? true
@@ -9,9 +9,9 @@ tcl.mkTclDerivation rec {
   pname = "tcllib";
   version = "1.21";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
-    sha256 = "sha256-RrK7XsgEk2OuAWRa8RvaO9tdsQYp6AfYHRrUbNG+rVA=";
+    hash = "sha256-p8thpRpC+9k/LvbBFaSOIpDXuhMlEWhs0qbrjtKcTzQ=";
   };
 
   nativeBuildInputs = lib.optional withCritcl critcl;
