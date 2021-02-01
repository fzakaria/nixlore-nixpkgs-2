From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Respond to review
Date: Mon, 01 Feb 2021 20:48:17 +0000
Message-ID: <111609.patch.e0a08e98c0bc@nixpkgs.nixlore.dev>
In-Reply-To: <111609@nixpkgs.nixlore.dev>
References: <111609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111609/commits/e0a08e98c0bcaf87420d0986d7e96a35607d7c1c
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux-mem-cpu-load/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/tmux-mem-cpu-load/default.nix b/pkgs/tools/misc/tmux-mem-cpu-load/default.nix
index 072c2bb99206..2f9f436a1499 100644
--- a/pkgs/tools/misc/tmux-mem-cpu-load/default.nix
+++ b/pkgs/tools/misc/tmux-mem-cpu-load/default.nix
@@ -1,24 +1,23 @@
-{ stdenv, fetchgit, cmake }:
+{ stdenv, lib, fetchFromGitHub, cmake }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "tmux-mem-cpu-load";
-  version = "v3.4.0";
+  version = "3.4.0";
 
-  src = fetchgit {
-    url = https://github.com/thewtex/tmux-mem-cpu-load.git;
-    rev = "54fdf3c68c13f7a5fd1a1e998d801d0a24dd910a";
+  src = fetchFromGitHub {
+    owner = "thewtex";
+    repo = "tmux-mem-cpu-load";
+    rev = "v${version}";
     sha256 = "1ybj513l4953jhayrzb47dlh4yv9bkvs0q1lfvky17v9fdkxgn2j";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [];
-
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "CPU, RAM, and load monitor for use with tmux";
     homepage = https://github.com/thewtex/tmux-mem-cpu-load;
     license = licenses.asl20;
     maintainers = with maintainers; [ thomasjm ];
-    platforms = with platforms; linux ++ darwin ++ freebsd ++ openbsd ++ netbsd;
+    platforms = platforms.all;
   };
 }
