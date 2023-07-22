From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tlsclient: rec -> finalAttrs pattern
Date: Sat, 22 Jul 2023 00:50:04 +0000
Message-ID: <244744.patch.98d4da0f82e4@nixpkgs.nixlore.dev>
In-Reply-To: <244744@nixpkgs.nixlore.dev>
References: <244744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244744/commits/98d4da0f82e46acdd96d5e1b31f2e064179dc3a8
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/tlsclient/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/tlsclient/default.nix b/pkgs/tools/admin/tlsclient/default.nix
index b26cb85a6e99..89c8af32c111 100644
--- a/pkgs/tools/admin/tlsclient/default.nix
+++ b/pkgs/tools/admin/tlsclient/default.nix
@@ -6,14 +6,14 @@
 , installShellFiles
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tlsclient";
   version = "1.5";
 
   src = fetchFromSourcehut {
     owner = "~moody";
     repo = "tlsclient";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-9LKx9x5Kx7Mo4EL/b89Mdsdu8NqVYxohn98XnF+IWXs=";
   };
 
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     mainProgram = "tlsclient";
     platforms = platforms.all;
   };
-}
+})
