From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmon: fix cross-compilation
Date: Sun, 04 Oct 2020 17:22:36 +0000
Message-ID: <99580.patch.ba4a9ef74227@nixpkgs.nixlore.dev>
In-Reply-To: <99580@nixpkgs.nixlore.dev>
References: <99580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99580/commits/ba4a9ef74227348b52537ed818a3e9f138dd6120
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$PKG_CONFIG must be an absolute path
---
 pkgs/tools/misc/bmon/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/bmon/default.nix b/pkgs/tools/misc/bmon/default.nix
index d99cce78bbfd..a98b2075ada6 100644
--- a/pkgs/tools/misc/bmon/default.nix
+++ b/pkgs/tools/misc/bmon/default.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses libconfuse libnl ];
 
+  preConfigure = ''
+    # Must be an absolute path
+    export PKG_CONFIG="$(command -v "$PKG_CONFIG")"
+  '';
+
   meta = with stdenv.lib; {
     description = "Network bandwidth monitor";
     homepage = "https://github.com/tgraf/bmon";
