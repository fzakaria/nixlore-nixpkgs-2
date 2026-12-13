From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uade: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:24:09 +0000
Message-ID: <601781.patch.e840eb41e62d@nixpkgs.nixlore.dev>
In-Reply-To: <601781@nixpkgs.nixlore.dev>
References: <601781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601781/commits/e840eb41e62df7aefc3c7f076ebd7fe8368c9fe1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uade/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ua/uade/package.nix b/pkgs/by-name/ua/uade/package.nix
index 8b539d25056a..62a0570076d4 100644
--- a/pkgs/by-name/ua/uade/package.nix
+++ b/pkgs/by-name/ua/uade/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  bashNonInteractive,
   gitUpdater,
   bencodetools,
   flac,
@@ -38,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "default='uade123'" "default='$out/bin/uade123'"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
@@ -45,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of mod2ogg2.sh
     bencodetools
     flac
     lame
