From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-trim: fix darwin build
Date: Tue, 21 Mar 2023 01:24:56 +0000
Message-ID: <222272.patch.45710e1d7df6@nixpkgs.nixlore.dev>
In-Reply-To: <222272@nixpkgs.nixlore.dev>
References: <222272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222272/commits/45710e1d7df65ff67cd70e64bcef0ea7a5a7cc68
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the required framework to dependencies.
---
 pkgs/applications/version-management/git-trim/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                           | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-trim/default.nix b/pkgs/applications/version-management/git-trim/default.nix
index a7dbf0c6ba4b..7e90b6e38035 100644
--- a/pkgs/applications/version-management/git-trim/default.nix
+++ b/pkgs/applications/version-management/git-trim/default.nix
@@ -7,6 +7,7 @@
 , libgit2
 , IOKit
 , CoreFoundation
+, Security
 , fetchpatch
 }:
 
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl libgit2 ]
-    ++ lib.optionals stdenv.isDarwin [ IOKit CoreFoundation ];
+    ++ lib.optionals stdenv.isDarwin [ IOKit CoreFoundation Security ];
 
   postInstall = ''
     install -Dm644 -t $out/share/man/man1/ docs/git-trim.1
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6213897591f..407a286a143f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1957,8 +1957,8 @@ with pkgs;
 
   git-town = callPackage ../applications/version-management/git-town { };
 
-  git-trim = callPackage ../applications/version-management/git-trim {
-    inherit (darwin.apple_sdk_11_0.frameworks) IOKit CoreFoundation;
+  git-trim = darwin.apple_sdk_11_0.callPackage ../applications/version-management/git-trim {
+    inherit (darwin.apple_sdk_11_0.frameworks) IOKit CoreFoundation Security;
   };
 
   git-up = callPackage ../applications/version-management/git-up {
