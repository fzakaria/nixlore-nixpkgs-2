From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] jemalloc: add perl for the jeprof shebang
Date: Sun, 13 Dec 2026 20:23:22 +0000
Message-ID: <602000.patch.6e080e53d93d@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/6e080e53d93d9b09645fcde2d35e4bd429e05c4f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jemalloc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 353a43bbacfc..f609e3605d2d 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   autoreconfHook,
   bashNonInteractive,
+  perl,
   # By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
   # then stops downstream builds (mariadb in particular) from detecting it. This
   # option should remove the prefix and give us a working jemalloc.
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bashNonInteractive
+    perl # Shebang of bin/jeprof
   ];
 
   strictDeps = true;
