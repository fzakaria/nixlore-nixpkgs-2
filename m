From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nix-prefetch-git: Fix inconsistency with fetchgit regarding deepClone"
Date: Thu, 30 Jun 2022 09:25:44 +0000
Message-ID: <179689.patch.57fe3c5d18cd@nixpkgs.nixlore.dev>
In-Reply-To: <179689@nixpkgs.nixlore.dev>
References: <179689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179689/commits/57fe3c5d18cd09e2a07b45a0dcdca89a456534c7
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1dfaad73ed98254c1c0522156fe45b115e0a8eb4.
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index f6a317a888a5..4e6f25b8dd7d 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -105,10 +105,6 @@ for arg; do
     fi
 done
 
-if test -n $deepClone; then
-    leaveDotGit=true
-fi
-
 if test -z "$url"; then
     usage
 fi
