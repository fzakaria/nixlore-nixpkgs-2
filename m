From: "Timon Stampfli" <timon@timon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srt-live-server: add missing ctime include
Date: Sat, 27 May 2023 11:04:51 +0000
Message-ID: <234409.patch.d07a2fc11806@nixpkgs.nixlore.dev>
In-Reply-To: <234409@nixpkgs.nixlore.dev>
References: <234409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234409/commits/d07a2fc11806b325b19cd9f9d4c0b60f316bf473
X-GitHub-Login: stammon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/srt-live-server/add-ctime-include.patch     | 11 +++++++++++
 pkgs/applications/video/srt-live-server/default.nix   |  3 +++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/video/srt-live-server/add-ctime-include.patch

diff --git a/pkgs/applications/video/srt-live-server/add-ctime-include.patch b/pkgs/applications/video/srt-live-server/add-ctime-include.patch
new file mode 100644
index 000000000000..2e1931ab1222
--- /dev/null
+++ b/pkgs/applications/video/srt-live-server/add-ctime-include.patch
@@ -0,0 +1,11 @@
+diff --git a/slscore/common.hpp b/slscore/common.hpp
+index 30aeeea..bed0e62 100644
+--- a/slscore/common.hpp
++++ b/slscore/common.hpp
+@@ -29,6 +29,7 @@
+ #include <stddef.h>
+ #include <stdint.h>
+ #include <string>
++#include <ctime>
+ #include <vector>
+ #include <unistd.h>
diff --git a/pkgs/applications/video/srt-live-server/default.nix b/pkgs/applications/video/srt-live-server/default.nix
index e02d15a595bf..8bc3cd330b65 100644
--- a/pkgs/applications/video/srt-live-server/default.nix
+++ b/pkgs/applications/video/srt-live-server/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
   patches = [
     # https://github.com/Edward-Wu/srt-live-server/pull/94
     ./fix-insecure-printfs.patch
+
+    # https://github.com/Edward-Wu/srt-live-server/pull/127  # adds `#include <ctime>`
+    ./add-ctime-include.patch
   ];
 
   buildInputs = [ srt zlib ];
