From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xterm: add bashNonInteractive for shebangs and luit to nativeBuildInputs
Date: Sun, 13 Dec 2026 20:20:12 +0000
Message-ID: <601996.patch.78f721989eaf@nixpkgs.nixlore.dev>
In-Reply-To: <601996@nixpkgs.nixlore.dev>
References: <601996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601996/commits/78f721989eaf3722122e52730d89c5aecf777bbd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xterm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index b39e4ab1b517..ba29697b4a77 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -19,6 +19,7 @@
   nixosTests,
   pkgsCross,
   gitUpdater,
+  bashNonInteractive,
   enableDecLocator ? true,
 }:
 
@@ -42,9 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     fontconfig
+    # configure probes for luit on PATH and bakes its path into the locale
+    # converter resource; luit stays in buildInputs for the run-time feature
+    luit
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of bin/uxterm and bin/koi8rxterm
     libxaw
     xorgproto
     libxt
