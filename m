From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "webkitgtk: remedy the build's confusion about the meaning of "truth""
Date: Tue, 02 Mar 2021 19:33:05 +0000
Message-ID: <114878.patch.e49890860450@nixpkgs.nixlore.dev>
In-Reply-To: <114878@nixpkgs.nixlore.dev>
References: <114878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114878/commits/e49890860450f92de56a781165d63f080fb84284
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d2aeeb0d20054a1ba2b9924b11471604488655f7.
---
 pkgs/development/libraries/webkitgtk/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 9127b1ca1299..490adf8e325c 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -155,9 +155,6 @@ stdenv.mkDerivation rec {
     "-DPORT=GTK"
     "-DUSE_LIBHYPHEN=OFF"
     "-DUSE_WPE_RENDERER=OFF"
-    # ensure backward compatibility with the latest version of icu:
-    # http://linuxfromscratch.org/blfs/view/svn/x/webkitgtk.html
-    "-DCMAKE_CXX_FLAGS=-DU_DEFINE_FALSE_AND_TRUE=1"
   ] ++ optionals stdenv.isDarwin [
     "-DENABLE_GRAPHICS_CONTEXT_3D=OFF"
     "-DENABLE_GTKDOC=OFF"
