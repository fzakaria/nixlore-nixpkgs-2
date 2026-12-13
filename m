From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boot: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:57:52 +0000
Message-ID: <602067.patch.5eee1625be2e@nixpkgs.nixlore.dev>
In-Reply-To: <602067@nixpkgs.nixlore.dev>
References: <602067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602067/commits/5eee1625be2e0207e2944783ec83628920d2c638
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boot/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/bo/boot/package.nix b/pkgs/by-name/bo/boot/package.nix
index c9387be25702..dd53bab36f7a 100644
--- a/pkgs/by-name/bo/boot/package.nix
+++ b/pkgs/by-name/bo/boot/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   jdk,
 }:
 
@@ -18,6 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   builder = ./builder.sh;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of boot
+  ];
+
   propagatedBuildInputs = [ jdk ];
 
   meta = {
