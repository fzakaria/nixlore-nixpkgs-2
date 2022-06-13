From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: Fix inconsistency with fetchgit regarding deepClone
Date: Mon, 13 Jun 2022 22:21:11 +0000
Message-ID: <177575.patch.1dfaad73ed98@nixpkgs.nixlore.dev>
In-Reply-To: <177575@nixpkgs.nixlore.dev>
References: <177575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177575/commits/1dfaad73ed98254c1c0522156fe45b115e0a8eb4
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetchgit function in nixpkgs sets the leaveDotGit argument to true
if deepClone is set to true. nix-prefetch-git did behave differently. It
would not assume --leave-dotGit if --deepClone is specified. With this
change the inconsistency is addressed by assuming --leave-dotGit if
--deepClone is specified.
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 4e6f25b8dd7d..f6a317a888a5 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -105,6 +105,10 @@ for arg; do
     fi
 done
 
+if test -n $deepClone; then
+    leaveDotGit=true
+fi
+
 if test -z "$url"; then
     usage
 fi
