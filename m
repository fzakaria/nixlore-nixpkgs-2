From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xterm: make Bash detectable by `patchShebangs`
Date: Sun, 01 Feb 2026 17:39:50 +0000
Message-ID: <485982.patch.415ee03c2640@nixpkgs.nixlore.dev>
In-Reply-To: <485982@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982/commits/415ee03c26402ef827f4f4fcbdc18554f1310777
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uxterm`s and `koi8xterm`s shebangs weren't originally patched
---
 pkgs/by-name/xt/xterm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index b39e4ab1b517..fb1a1e777142 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -11,6 +11,7 @@
   libice,
   xorgproto,
   luit,
+  bashNonInteractive,
   ncurses,
   freetype,
   fontconfig,
@@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libxft
     luit
+    # for `patchShebangs`
+    bashNonInteractive
   ];
 
   configureFlags = [
