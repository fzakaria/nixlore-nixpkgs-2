From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] galen: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:20 +0000
Message-ID: <601527.patch.96f09ca5e7d2@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/96f09ca5e7d203219f3b033b4879c1eff2372c6a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galen/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ga/galen/package.nix b/pkgs/by-name/ga/galen/package.nix
index 2ec44d138d8d..b079fe47ebf9 100644
--- a/pkgs/by-name/ga/galen/package.nix
+++ b/pkgs/by-name/ga/galen/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   jre8,
   unzip,
 }:
@@ -17,8 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "13dq8cf0yy24vym6z7p8hb0mybgpcl4j5crsaq8a6pjfxz6d17mq";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ unzip ];
 
+  # Shebang of galen
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     mkdir -p $out/bin
   '';
