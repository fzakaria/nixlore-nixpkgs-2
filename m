From: =?utf-8?q?Jonas_H=C3=B6glund?= <firefly@firefly.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: fetch provided hash specifically
Date: Wed, 10 Feb 2021 12:02:40 +0000
Message-ID: <112645.patch.3ad5ec5a8c8e@nixpkgs.nixlore.dev>
In-Reply-To: <112645@nixpkgs.nixlore.dev>
References: <112645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112645/commits/3ad5ec5a8c8e164e38776685f4b019afe0deb9fb
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide the hash explicitly as <refspec> to `git fetch` instead of fetching
the default refspecs, since it's possible the hash isn't in one of those
histories.
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 3cb115c5e6e6..41cebed46f14 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -139,7 +139,7 @@ url_to_name(){
     fi
 }
 
-# Fetch everything and checkout the right sha1
+# Fetch and checkout the right sha1
 checkout_hash(){
     local hash="$1"
     local ref="$2"
@@ -148,7 +148,7 @@ checkout_hash(){
         hash=$(hash_from_ref "$ref")
     fi
 
-    clean_git fetch -t ${builder:+--progress} origin || return 1
+    clean_git fetch -t ${builder:+--progress} origin "$hash" || return 1
     clean_git checkout -b "$branchName" "$hash" || return 1
 }
 
