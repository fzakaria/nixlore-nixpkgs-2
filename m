From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] omorfi: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:12:02 +0000
Message-ID: <601519.patch.33a50d6ff36e@nixpkgs.nixlore.dev>
In-Reply-To: <601519@nixpkgs.nixlore.dev>
References: <601519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601519/commits/33a50d6ff36e2db0815f668e41387b0d1c6c58c5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omorfi/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/om/omorfi/package.nix b/pkgs/by-name/om/omorfi/package.nix
index 7ebf4943e2be..b5ae2d56b339 100644
--- a/pkgs/by-name/om/omorfi/package.nix
+++ b/pkgs/by-name/om/omorfi/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   autoreconfHook,
+  bashNonInteractive,
   cg3,
   fetchFromGitHub,
   fetchpatch,
@@ -41,17 +42,23 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/share/omorfi/{omorfi.hyphenate-rules.hfst,omorfi.hyphenate.hfst}
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     cg3
+    hfst # hfst-lexc and other tools
     makeWrapper
     pkg-config
     python3
+    python3.pkgs.hfst # AX_PYTHON_MODULE([libhfst])
     zip
     python3.pkgs.wrapPython
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of installed bash scripts
     python3.pkgs.hfst
     hfst-ospell
     libvoikko
@@ -80,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-lemmatiser"
     "--enable-segmenter"
     "--enable-hyphenator"
+    "ac_cv_path_HOSPELL=${lib.getExe' hfst-ospell "hfst-ospell"}"
   ];
 
   meta = {
