From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sundtek: deprecate phases and fix sha256
Date: Mon, 02 Aug 2021 19:21:41 +0000
Message-ID: <132446.patch.2ab5a84bac03@nixpkgs.nixlore.dev>
In-Reply-To: <132446@nixpkgs.nixlore.dev>
References: <132446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132446/commits/2ab5a84bac03c50d41848de104770d9ccb55f77d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/sundtek/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/drivers/sundtek/default.nix b/pkgs/misc/drivers/sundtek/default.nix
index d52f9dd7cde3..d81a278ec135 100644
--- a/pkgs/misc/drivers/sundtek/default.nix
+++ b/pkgs/misc/drivers/sundtek/default.nix
@@ -10,18 +10,19 @@ let
     else
     if isi686 then "32bit"
     else throw "${system} not considered in build derivation. Might still be supported.";
+  sha256 = with stdenv;
+    if isx86_64 then "1jfsng5n3phw5rqpkid9m5j7m7zgj5bifh7swvba7f97y6imdaax"
+    else "15y6r5w306pcq4g1rn9f7vf70f3a7qhq237ngaf0wxh2nr0aamxp";
 
 in
   stdenv.mkDerivation {
     src = fetchurl {
       url = "http://www.sundtek.de/media/netinst/${platform}/installer.tar.gz";
-      sha256 = "15y6r5w306pcq4g1rn9f7vf70f3a7qhq237ngaf0wxh2nr0aamxp";
+      sha256 = sha256;
     };
     pname = "sundtek";
     inherit version;
 
-    phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
-
     sourceRoot = ".";
 
     installPhase = ''
