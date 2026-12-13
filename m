From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gjs: add bashNonInteractive for the installed-tests shebangs
Date: Sun, 13 Dec 2026 20:14:07 +0000
Message-ID: <601993.patch.38b0c0579767@nixpkgs.nixlore.dev>
In-Reply-To: <601993@nixpkgs.nixlore.dev>
References: <601993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601993/commits/38b0c0579767ff5140328e10e1dc2739a563d7aa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gj/gjs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 66df42e871ca..e24ea11e1a0b 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -2,6 +2,7 @@
   fetchurl,
   lib,
   stdenv,
+  bashNonInteractive,
   meson,
   mesonEmulatorHook,
   ninja,
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the installed-tests shell scripts
     cairo
     readline
     libsysprof-capture
