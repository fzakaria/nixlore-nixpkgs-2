From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netdata: 1.33.1 -> 1.34.1
Date: Tue, 31 May 2022 08:27:21 +0000
Message-ID: <175580.patch.12fcbe7c93d3@nixpkgs.nixlore.dev>
In-Reply-To: <175580@nixpkgs.nixlore.dev>
References: <175580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175580/commits/12fcbe7c93d3c6c66fde48224585fada29e14040
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ab4d2f39e05ff5250bcdcbd97f41ec81b4d320b)
---
 pkgs/tools/system/netdata/default.nix        |  6 ++---
 pkgs/tools/system/netdata/fix-protobuf.patch | 23 --------------------
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/tools/system/netdata/fix-protobuf.patch

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 6220e15a3a3f..b194b2f2a4b2 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -16,14 +16,14 @@ with lib;
 let
   go-d-plugin = callPackage ./go.d.plugin.nix {};
 in stdenv.mkDerivation rec {
-  version = "1.33.1";
+  version = "1.34.1";
   pname = "netdata";
 
   src = fetchFromGitHub {
     owner = "netdata";
     repo = "netdata";
     rev = "v${version}";
-    sha256 = "sha256-4rx8EHtOSd/lHcSHZCtiXkjJjL7B175cVGvFOZ9Bzi8=";
+    sha256 = "sha256-MGXHIbmoPRyjjYHV/RD9sd8Dn74YVlET2V3d/wJ3blo=";
     fetchSubmodules = true;
   };
 
@@ -49,8 +49,6 @@ in stdenv.mkDerivation rec {
     # Therefore we put it into `/run/netdata`, which is owned
     # by netdata only.
     ./ipc-socket-in-run.patch
-    # This is only needed for 1.33.1, remove on the next release
-    ./fix-protobuf.patch
   ];
 
   NIX_CFLAGS_COMPILE = optionalString withDebug "-O1 -ggdb -DNETDATA_INTERNAL_CHECKS=1";
diff --git a/pkgs/tools/system/netdata/fix-protobuf.patch b/pkgs/tools/system/netdata/fix-protobuf.patch
deleted file mode 100644
index 963e307ec771..000000000000
--- a/pkgs/tools/system/netdata/fix-protobuf.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/daemon/buildinfo.c b/daemon/buildinfo.c
-index b64a78f29..ccd1c884d 100644
---- a/daemon/buildinfo.c
-+++ b/daemon/buildinfo.c
-@@ -60,7 +60,6 @@
- // Optional libraries
- 
- #ifdef HAVE_PROTOBUF
--#if defined(ACLK_NG) || defined(ENABLE_PROMETHEUS_REMOTE_WRITE)
- #define FEAT_PROTOBUF 1
- #ifdef BUNDLED_PROTOBUF
- #define FEAT_PROTOBUF_BUNDLED " (bundled)"
-@@ -71,10 +70,6 @@
- #define FEAT_PROTOBUF 0
- #define FEAT_PROTOBUF_BUNDLED ""
- #endif
--#else
--#define FEAT_PROTOBUF 0
--#define FEAT_PROTOBUF_BUNDLED ""
--#endif
- 
- #ifdef ENABLE_JSONC
- #define FEAT_JSONC 1
