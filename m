From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/37] cups: fix static build
Date: Sun, 29 Aug 2021 17:59:43 +0000
Message-ID: <136107.patch.f221170aa73f@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/f221170aa73fbcba2d319b883cb7e4ac7cb435fb
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index e12f11b814c4..36a2a3de4588 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -98,6 +98,25 @@ in rec {
     stdenv = super.stdenv;
   };
 
+  cups = super.cups.overrideAttrs (old: {
+    # Proper use of pkg-config --static is a better way to do this
+    # the right way, keeping the order correct manually is a pain
+    NIX_LDFLAGS = let
+      libs = [
+        "-lavahi-common"
+        "-ldbus-1"
+        "-lunistring"
+        "-lgnutls"
+        "-lp11-kit"
+        "-lffi"
+        "-ltasn1"
+        "-lhogweed"
+        "-lnettle"
+        "-lgmp"
+      ];
+    in " ${super.lib.concatStringsSep " " libs}";
+  });
+
   curl = super.curl.override {
     # brotli doesn't build static (Mar. 2021)
     brotliSupport = false;
