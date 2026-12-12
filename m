From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] httrack: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:37:57 +0000
Message-ID: <601270.patch.0be5f5629c60@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270/commits/0be5f5629c609cbb7b0194604d1176dc64bc7487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212113757.kUV32SAVCwGgw8K2x0zAGDb4Lq4K0oBDRtWPzyFigY8@z>

---
 pkgs/by-name/ht/httrack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index 0a53560ff6e99..e438ac61b9582 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   zlib,
   openssl,
   libiconv,
@@ -16,7 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Hap+wBU+wW5r6oCcLYgpzt3w4G90Rx+gUo/78gJ19fE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of webhttrack
     libiconv
     openssl
     zlib
