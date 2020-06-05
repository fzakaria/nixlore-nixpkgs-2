From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] idris2: special case for x86_64-darwin build
Date: Fri, 05 Jun 2020 16:11:37 +0000
Message-ID: <89548.patch.19e8aa1a1bb1@nixpkgs.nixlore.dev>
In-Reply-To: <89548@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548/commits/19e8aa1a1bb1507a99600ccdd0fec1820197cbbb
X-GitHub-Login: davlum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris2/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index 52669c1a9446..53648fec492c 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -22,7 +22,10 @@ stdenv.mkDerivation rec {
     patchShebangs --build tests
   '';
 
-  makeFlags = [ "PREFIX=$(out) OS=" ];
+  makeFlags =
+    if builtins.currentSystem == "x86_64-darwin"
+    then [ "PREFIX=$(out)" "OS=" ]
+    else [ "PREFIX=$(out)" ];
 
   # The name of the main executable of pkgs.chez is `scheme`
   buildFlags = [ "bootstrap-build" "SCHEME=scheme" ];
@@ -39,6 +42,7 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/idris-lang/Idris2;
     license = stdenv.lib.licenses.bsd3;
     maintainers = with stdenv.lib.maintainers; [ wchresta ];
+    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
   };
 }
 
