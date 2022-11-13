From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/78] flutter: Remove cached Git package Git directories
Date: Sun, 13 Nov 2022 13:26:07 +0000
Message-ID: <201027.patch.f00f918e274b@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/f00f918e274bcba8e2265f97cf472bb7fa981d51
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pub does not perform any Git operations on the cached package directly, instead cloning it through a mirror.

The .git directories are not needed, and are a source of non-determinism.
---
 pkgs/build-support/flutter/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index f40c2736f24a..2fec501de3ea 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -29,8 +29,6 @@ let
     dontBuild = true;
 
     installPhase = ''
-      . ${../fetchgit/deterministic-git}
-
       TMP=$(mktemp -d)
       export HOME="$TMP"
 
@@ -50,17 +48,18 @@ let
 
       # nuke nondeterminism
 
-      # deterministic git repos
-      find "$PUB_CACHE" -iname .git -type d | while read -r repoGit; do
-        make_deterministic_repo "$(dirname "$repoGit")"
-      done
+      # Remove Git directories in the Git package cache - these are rarely used by Pub,
+      # which instead maintains a corresponsing mirror and clones cached packages through it.
+      find "$PUB_CACHE" -name .git -type d -prune -exec rm -rf {} +
 
-      # Impure package cache files
+      # Remove continuously updated package metadata caches
       rm -rf "$PUB_CACHE"/hosted/*/.cache # Not pinned by pubspec.lock
+      rm -rf "$PUB_CACHE"/git/cache/*/* # Recreate this on the other end. See: https://github.com/dart-lang/pub/blob/c890afa1d65b340fa59308172029680c2f8b0fc6/lib/src/source/git.dart#L531
+
+      # Miscelaneous transient package cache files
       rm -f "$PUB_CACHE"/README.md # May change with different Dart versions
       rm -rf "$PUB_CACHE"/_temp # https://github.com/dart-lang/pub/blob/c890afa1d65b340fa59308172029680c2f8b0fc6/lib/src/system_cache.dart#L131
       rm -rf "$PUB_CACHE"/log # https://github.com/dart-lang/pub/blob/c890afa1d65b340fa59308172029680c2f8b0fc6/lib/src/command.dart#L348
-      rm -rf "$PUB_CACHE"/git/cache/*/* # Recreate this on the other end. See: https://github.com/dart-lang/pub/blob/c890afa1d65b340fa59308172029680c2f8b0fc6/lib/src/source/git.dart#L531
     '';
 
     GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
