From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ugrep: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:48:46 +0000
Message-ID: <602061.patch.ec34cbf36728@nixpkgs.nixlore.dev>
In-Reply-To: <602061@nixpkgs.nixlore.dev>
References: <602061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602061/commits/ec34cbf367282351f121521312143cb0f7c954a2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugrep/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ug/ugrep/package.nix b/pkgs/by-name/ug/ugrep/package.nix
index 1a71b5121fab..3beff0722c44 100644
--- a/pkgs/by-name/ug/ugrep/package.nix
+++ b/pkgs/by-name/ug/ugrep/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   boost,
   brotli,
   bzip2,
@@ -48,9 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KLVSsl8I4plrKVHfPD1rFumun4Bo2DEV+mGLS95U9WE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of ug+ and ugrep+
     boost
     brotli
     bzip2
