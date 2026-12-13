From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bedops: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:05:55 +0000
Message-ID: <601769.patch.6a14c57ccc59@nixpkgs.nixlore.dev>
In-Reply-To: <601769@nixpkgs.nixlore.dev>
References: <601769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601769/commits/6a14c57ccc59b4c57ce9a17cadf8eee44a43f558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bedops/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/be/bedops/package.nix b/pkgs/by-name/be/bedops/package.nix
index 007bc6e14482..1645178f9299 100644
--- a/pkgs/by-name/be/bedops/package.nix
+++ b/pkgs/by-name/be/bedops/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   zlib,
   bzip2,
   jansson,
@@ -19,7 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-IF2MWGpdnP8PKwLRboe5bxu8N+gV4qZ82BemJE/JCU0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of the bam2bed, bam2starch and other scripts
     zlib
     bzip2
     jansson
