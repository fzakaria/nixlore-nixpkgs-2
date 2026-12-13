From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] geos: add bashNonInteractive for the geos-config shebang
Date: Sun, 13 Dec 2026 20:26:18 +0000
Message-ID: <602001.patch.40c5931f90f4@nixpkgs.nixlore.dev>
In-Reply-To: <602001@nixpkgs.nixlore.dev>
References: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001/commits/40c5931f90f4543f0aa66a987fc8d524862b8f8d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geos/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 7d34f8ee7afb..358dab75d714 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   callPackage,
   fetchFromGitHub,
   testers,
@@ -21,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of bin/geos-config
+  ];
+
   strictDeps = true;
 
   doCheck = true;
