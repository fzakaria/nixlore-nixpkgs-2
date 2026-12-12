From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nifi: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:18:14 +0000
Message-ID: <601522.patch.9043a0849b3b@nixpkgs.nixlore.dev>
In-Reply-To: <601522@nixpkgs.nixlore.dev>
References: <601522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601522/commits/9043a0849b3b9a417c86d75cfccdfd917abb51f5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nifi/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nifi/package.nix b/pkgs/by-name/ni/nifi/package.nix
index 4830730548aa..bd49b4d521fc 100644
--- a/pkgs/by-name/ni/nifi/package.nix
+++ b/pkgs/by-name/ni/nifi/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   makeWrapper,
   jdk11,
   nixosTests,
@@ -16,8 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YFQIV2/B+8/fBmrWPs7Q3FkqaIxBqNBP0BIkIm4M7Zo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jdk11 ];
+  buildInputs = [
+    bashNonInteractive # Shebang of nifi-env.sh
+    jdk11
+  ];
 
   installPhase = ''
     cp -r ../$sourceRoot $out
