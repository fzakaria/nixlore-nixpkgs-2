From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bitlbee-facebook: Add agent version bump patch
Date: Thu, 11 Feb 2021 11:59:36 +0000
Message-ID: <112760.patch.3d0cd158ad17@nixpkgs.nixlore.dev>
In-Reply-To: <112760@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760/commits/3d0cd158ad1774694309bd0b5eedd4e2b3696a3d
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin has recently stopped working. The patch was very simple but
hasn't made it into a release yet. Without it the plugin is fairly
useless currently.
---
 ...FB_ORCA_AGENT-version-once-again-208.patch | 49 +++++++++++++++++++
 .../bitlbee-facebook/default.nix              |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch
new file mode 100644
index 000000000000..0a15f4c7541f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch
@@ -0,0 +1,49 @@
+From 49ea312d98b0578b9b2c1ff759e2cfa820a41f4d Mon Sep 17 00:00:00 2001
+From: Frantisek Sumsal <frantisek@sumsal.cz>
+Date: Wed, 20 Jan 2021 13:19:45 +0100
+Subject: [PATCH] Bump the FB_ORCA_AGENT version once again (#208)
+
+* Bump the FB_ORCA_AGENT version once again
+
+Recently FB started returning ERROR_QUEUE_UNDERFLOW upon login (again).
+Given the similarity to #180, the fix seemed quite straightforward, and
+it indeed is - bumping the client version fixes the login issue.
+
+Fixes: #207
+
+* Bump Travis CI to Ubuntu Focal
+---
+ .travis.yml             | 1 +
+ facebook/facebook-api.h | 2 +-
+ 2 files changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/.travis.yml b/.travis.yml
+index 91bbfaf..4c7c02c 100644
+--- a/.travis.yml
++++ b/.travis.yml
+@@ -5,6 +5,7 @@ notifications:
+ 
+ os:
+   - linux
++dist: focal
+ 
+ compiler:
+   - gcc
+diff --git a/facebook/facebook-api.h b/facebook/facebook-api.h
+index 988dbf5..cecfa05 100644
+--- a/facebook/facebook-api.h
++++ b/facebook/facebook-api.h
+@@ -117,7 +117,7 @@
+  *
+  */
+ 
+-#define FB_ORCA_AGENT "[FBAN/Orca-Android;FBAV/192.0.0.31.101;FBBV/14477681]"
++#define FB_ORCA_AGENT "[FBAN/Orca-Android;FBAV/537.0.0.31.101;FBBV/14477681]"
+ 
+ /**
+  * FB_API_AGENT:
+
+base-commit: 767694aeb105c0c21acbd77c39b90e6c112d12e8
+-- 
+2.17.2 (Apple Git-113)
+
diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
index 8023c70fe5fd..f4d454fe7a44 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "1yjhjhk3jzjip13lq009vlg84lm2lzwhac5jy0aq3vkcz6rp94rc";
   };
 
+  patches = [ ./0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch ];
+
   nativeBuildInputs = [ autoconf automake libtool pkg-config ];
 
   buildInputs = [ bitlbee json-glib ];
