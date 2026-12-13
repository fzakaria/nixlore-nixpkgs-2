From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] goattracker: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:21:24 +0000
Message-ID: <602046.patch.0acc1b6d0dc1@nixpkgs.nixlore.dev>
In-Reply-To: <602046@nixpkgs.nixlore.dev>
References: <602046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602046/commits/0acc1b6d0dc13cf99a630834115462c04c0ae428
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goattracker/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/go/goattracker/package.nix b/pkgs/by-name/go/goattracker/package.nix
index 492f1e8fafd5..874f7d831111 100644
--- a/pkgs/by-name/go/goattracker/package.nix
+++ b/pkgs/by-name/go/goattracker/package.nix
@@ -47,6 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "src";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     copyDesktopItems
     unzip
@@ -62,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
     make clean
   '';
 
+  postPatch = ''
+    substituteInPlace makefile \
+      --replace-fail "sdl-config" "${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  '';
+
   # The destination does not get created automatically.
   preBuild = ''
     mkdir -p $out/bin
