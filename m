From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jumpnbump: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:24:27 +0000
Message-ID: <602049.patch.09fe90ee9d0f@nixpkgs.nixlore.dev>
In-Reply-To: <602049@nixpkgs.nixlore.dev>
References: <602049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602049/commits/09fe90ee9d0fd1e4e8156905034ffb7eef684592
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jumpnbump/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ju/jumpnbump/package.nix b/pkgs/by-name/ju/jumpnbump/package.nix
index 76334bc79917..0f5743c19236 100644
--- a/pkgs/by-name/ju/jumpnbump/package.nix
+++ b/pkgs/by-name/ju/jumpnbump/package.nix
@@ -33,6 +33,15 @@ stdenv.mkDerivation {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  # Host sdl2-config, which is not on PATH with strictDeps
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     python3Packages.wrapPython
     wrapGAppsHook3
@@ -43,6 +52,7 @@ stdenv.mkDerivation {
     SDL2_mixer
     SDL2_net
     gtk3
+    python3Packages.python # Shebang of bin/.jumpnbump-menu-wrapped
   ];
 
   postInstall = ''
