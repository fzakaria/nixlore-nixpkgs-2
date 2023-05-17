From: =?utf-8?q?Stephan_He=C3=9Felmann?= <shesselm@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-mit: add AppKit on darwin
Date: Wed, 17 May 2023 23:39:49 +0000
Message-ID: <232523.patch.237bb144f3cd@nixpkgs.nixlore.dev>
In-Reply-To: <232523@nixpkgs.nixlore.dev>
References: <232523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232523/commits/237bb144f3cd30eaa00c973aa6a5684a6a20caa3
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-mit/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix                          | 4 +++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-mit/default.nix b/pkgs/applications/version-management/git-mit/default.nix
index 513045436ed9..c1540e19a748 100644
--- a/pkgs/applications/version-management/git-mit/default.nix
+++ b/pkgs/applications/version-management/git-mit/default.nix
@@ -7,6 +7,9 @@
 , libssh2
 , zlib
 , pkg-config
+, AppKit
+, testers
+, git-mit
 }:
 
 let
@@ -29,7 +32,11 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl libgit2 libssh2 zlib ];
+  buildInputs = [ openssl libgit2 libssh2 zlib ] ++ lib.optionals stdenv.isDarwin [ AppKit ];
+
+  passthru.tests.version = testers.testVersion {
+    package = git-mit;
+  };
 
   meta = {
     description = "Minimalist set of hooks to aid pairing and link commits to issues";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78db7fe2748e..0c5b27a40ad6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1977,7 +1977,9 @@ with pkgs;
 
   git-lfs = lowPrio (callPackage ../applications/version-management/git-lfs { });
 
-  git-mit = callPackage ../applications/version-management/git-mit { };
+  git-mit = callPackage ../applications/version-management/git-mit {
+    inherit (darwin.apple_sdk.frameworks) AppKit;
+  };
 
   git-my = callPackage ../applications/version-management/git-my { };
 
