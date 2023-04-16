From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gavin-bc: fix configureFlags
Date: Sun, 16 Apr 2023 21:18:43 +0000
Message-ID: <226534.patch.a4ca254d3f58@nixpkgs.nixlore.dev>
In-Reply-To: <226534@nixpkgs.nixlore.dev>
References: <226534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226534/commits/a4ca254d3f58b96dce91fcc93dca37a2bc0f68c4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gavin-bc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/gavin-bc/default.nix b/pkgs/tools/misc/gavin-bc/default.nix
index ade42a7d0d3a..7f1a78824674 100644
--- a/pkgs/tools/misc/gavin-bc/default.nix
+++ b/pkgs/tools/misc/gavin-bc/default.nix
@@ -9,7 +9,7 @@
 
 assert lib.elem historyType [ "editline" "readline" "internal" ];
 assert lib.elem predefinedBuildType [ "BSD" "GNU" "GDH" "DBG" ];
-stdenv.mkDerivation (self: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gavin-bc";
   version = "6.2.4";
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (self: {
     domain = "git.gavinhoward.com";
     owner = "gavin";
     repo = "bc";
-    rev = self.version;
+    rev = finalAttrs.version;
     hash = "sha256-KQheSyBbxh2ROOvwt/gqhJM+qWc+gDS/x4fD6QIYUWw=";
   };
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (self: {
 
   configureFlags = [
     "--disable-nls"
-    "--predefined-build-type=${historyType}"
+    "--predefined-build-type=${predefinedBuildType}"
   ]
   ++ (lib.optional (historyType == "editline") "--enable-editline")
   ++ (lib.optional (historyType == "readline") "--enable-readline");
