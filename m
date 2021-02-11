From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] bitlbee-facebook: Switch to fetchpatch
Date: Thu, 11 Feb 2021 11:59:39 +0000
Message-ID: <112760.patch.f40184c05e30@nixpkgs.nixlore.dev>
In-Reply-To: <112760@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760/commits/f40184c05e30a059ca1be876dc34f62f86a4bcb4
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using fetchpatch we avoid including another patch file in Nixpkgs.
One difference with the generated patch file is the base commit isn't
included in the patches from GitHub. The `patch` tool probably doesn't
look at these anyway so it might not matter.
---
 ...FB_ORCA_AGENT-version-once-again-208.patch | 49 -------------------
 .../bitlbee-facebook/default.nix              | 13 +++--
 2 files changed, 10 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch
deleted file mode 100644
index 0a15f4c7541f..000000000000
--- a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From 49ea312d98b0578b9b2c1ff759e2cfa820a41f4d Mon Sep 17 00:00:00 2001
-From: Frantisek Sumsal <frantisek@sumsal.cz>
-Date: Wed, 20 Jan 2021 13:19:45 +0100
-Subject: [PATCH] Bump the FB_ORCA_AGENT version once again (#208)
-
-* Bump the FB_ORCA_AGENT version once again
-
-Recently FB started returning ERROR_QUEUE_UNDERFLOW upon login (again).
-Given the similarity to #180, the fix seemed quite straightforward, and
-it indeed is - bumping the client version fixes the login issue.
-
-Fixes: #207
-
-* Bump Travis CI to Ubuntu Focal
----
- .travis.yml             | 1 +
- facebook/facebook-api.h | 2 +-
- 2 files changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/.travis.yml b/.travis.yml
-index 91bbfaf..4c7c02c 100644
---- a/.travis.yml
-+++ b/.travis.yml
-@@ -5,6 +5,7 @@ notifications:
- 
- os:
-   - linux
-+dist: focal
- 
- compiler:
-   - gcc
-diff --git a/facebook/facebook-api.h b/facebook/facebook-api.h
-index 988dbf5..cecfa05 100644
---- a/facebook/facebook-api.h
-+++ b/facebook/facebook-api.h
-@@ -117,7 +117,7 @@
-  *
-  */
- 
--#define FB_ORCA_AGENT "[FBAN/Orca-Android;FBAV/192.0.0.31.101;FBBV/14477681]"
-+#define FB_ORCA_AGENT "[FBAN/Orca-Android;FBAV/537.0.0.31.101;FBBV/14477681]"
- 
- /**
-  * FB_API_AGENT:
-
-base-commit: 767694aeb105c0c21acbd77c39b90e6c112d12e8
--- 
-2.17.2 (Apple Git-113)
-
diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
index 2323191e24c2..dde98d69331d 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, stdenv, bitlbee, autoconf, automake, libtool, pkg-config, glib, json-glib }:
+{ lib, fetchFromGitHub, fetchpatch, stdenv, bitlbee, autoconf, automake, libtool, pkg-config, glib, json-glib }:
 
 with lib;
 stdenv.mkDerivation rec {
@@ -13,8 +13,15 @@ stdenv.mkDerivation rec {
   };
 
   # TODO: This patch should be included with the next release after v1.2.1
-  #       these lines and the patch should be removed when this happens.
-  patches = [ ./0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch ];
+  #       these lines should be removed when this happens.
+  patches = [
+    (fetchpatch {
+        name = "FB_ORCA_AGENT_version_bump.patch";
+        url = "https://github.com/bitlbee/bitlbee-facebook/commit/49ea312d98b0578b9b2c1ff759e2cfa820a41f4d.patch";
+        sha256 = "1c7ipbjg3560hg90zmg9r599287xfka1f7wxhiqzknikcjrcj8br";
+      }
+    )
+  ];
 
   nativeBuildInputs = [ autoconf automake libtool pkg-config ];
 
