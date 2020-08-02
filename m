From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 02 Aug 2020 18:56:02 +0000
Message-ID: <94567.patch.af59cc5d51e4@nixpkgs.nixlore.dev>
In-Reply-To: <94567@nixpkgs.nixlore.dev>
References: <94567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94567/commits/af59cc5d51e431257546db9035c6571aa67c0088
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/cached-nix-shell/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/nix/cached-nix-shell/default.nix b/pkgs/tools/nix/cached-nix-shell/default.nix
index 2a4177823f9c..0b40e2b71435 100644
--- a/pkgs/tools/nix/cached-nix-shell/default.nix
+++ b/pkgs/tools/nix/cached-nix-shell/default.nix
@@ -28,9 +28,13 @@ in rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ ronn ];
 
-  postBuild = "make -f nix/Makefile post-build";
+  postBuild = ''
+    make -f nix/Makefile post-build
+  '';
 
-  postInstall = "make -f nix/Makefile post-install";
+  postInstall = ''
+    make -f nix/Makefile post-install
+  '';
 
   meta = with stdenv.lib; {
     description = "Instant startup time for nix-shell";
