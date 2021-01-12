From: "Michael Fellinger" <michael.fellinger@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crystal: fix darwin builds
Date: Tue, 12 Jan 2021 18:37:26 +0000
Message-ID: <109137.patch.8cecacfaba2a@nixpkgs.nixlore.dev>
In-Reply-To: <109137@nixpkgs.nixlore.dev>
References: <109137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109137/commits/8cecacfaba2a00b448576584383f40ef9aa62848
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index fa8198fabad9..0ace14f0dfdc 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -151,6 +151,11 @@ let
         # crystal used to build this one.
         CRYSTAL_LIBRARY_PATH = "${placeholder "lib"}/crystal";
 
+        postBuild = ''
+          install -dm755 $lib/crystal
+          cp -r src/* $lib/crystal/
+        '';
+
         # We *have* to add `which` to the PATH or crystal is unable to build
         # stuff later if which is not available.
         installPhase = ''
@@ -163,8 +168,6 @@ let
             --suffix CRYSTAL_LIBRARY_PATH : ${
               lib.makeLibraryPath (commonBuildInputs extraBuildInputs)
             }
-          install -dm755 $lib/crystal
-          cp -r src/* $lib/crystal/
 
           install -dm755 $out/share/doc/crystal/api
           cp -r docs/* $out/share/doc/crystal/api/
