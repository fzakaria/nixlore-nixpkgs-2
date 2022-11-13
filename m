From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/78] dart.fetch-dart-deps: Don't delete .git/pub-packages
Date: Sun, 13 Nov 2022 13:26:13 +0000
Message-ID: <201027.patch.0e5db63dc3a1@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/0e5db63dc3a1ba3b434b993536c508b69e9a63b8
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/fetch-dart-deps/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
index cf0d66c287c9..c87714202776 100644
--- a/pkgs/build-support/dart/fetch-dart-deps/default.nix
+++ b/pkgs/build-support/dart/fetch-dart-deps/default.nix
@@ -107,7 +107,12 @@ let
 
         # Remove Git directories in the Git package cache - these are rarely used by Pub,
         # which instead maintains a corresponsing mirror and clones cached packages through it.
-        find "$PUB_CACHE" -name .git -type d -prune -exec rm -rf {} +
+        #
+        # An exception is made to keep .git/pub-packages files, which are important.
+        # https://github.com/dart-lang/pub/blob/c890afa1d65b340fa59308172029680c2f8b0fc6/lib/src/source/git.dart#L621
+        if [ -d "$PUB_CACHE"/git ]; then
+          find "$PUB_CACHE"/git -maxdepth 4 -path "*/.git/*" ! -name "pub-packages" -prune -exec rm -rf {} +
+        fi
 
         # Remove continuously updated package metadata caches
         rm -rf "$PUB_CACHE"/hosted/*/.cache # Not pinned by pubspec.lock
