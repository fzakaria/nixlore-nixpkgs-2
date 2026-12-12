From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] cgui: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:22 +0000
Message-ID: <601557.patch.2411e964e729@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/2411e964e7297d7137c8cccfb013aec2bd4c50b8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgui/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgui/package.nix b/pkgs/by-name/cg/cgui/package.nix
index abd0c6eaa952..762989f84ab3 100644
--- a/pkgs/by-name/cg/cgui/package.nix
+++ b/pkgs/by-name/cg/cgui/package.nix
@@ -21,10 +21,21 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-gcc15.patch
   ];
 
-  buildInputs = [
+  postPatch = ''
+    substituteInPlace misc/makefile.uni \
+      --replace-fail "allegro-config" "${lib.getExe' allegro "allegro-config"}"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     texinfo
-    allegro
     perl
+  ];
+
+  buildInputs = [
+    allegro
     libx11
   ];
 
