From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liquid-dsp: modernize
Date: Wed, 02 Dec 2026 15:43:17 +0000
Message-ID: <596677.patch.2805e6e146a4@nixpkgs.nixlore.dev>
In-Reply-To: <596677@nixpkgs.nixlore.dev>
References: <596677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596677/commits/2805e6e146a4c1bbd5490521cc1a66477710069d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquid-dsp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/liquid-dsp/package.nix b/pkgs/by-name/li/liquid-dsp/package.nix
index d8369750ab26..2d2cfcebe10d 100644
--- a/pkgs/by-name/li/liquid-dsp/package.nix
+++ b/pkgs/by-name/li/liquid-dsp/package.nix
@@ -7,15 +7,18 @@
   fixDarwinDylibNames,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "liquid-dsp";
   version = "1.8.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "jgaeddert";
     repo = "liquid-dsp";
-    rev = "v${version}";
-    sha256 = "sha256-1MofiIa2GoXRZNi4G7yZAXhQPCXm9iC1VJk7jXFj+jg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1MofiIa2GoXRZNi4G7yZAXhQPCXm9iC1VJk7jXFj+jg=";
   };
 
   patches = [
@@ -48,4 +51,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ iank ];
   };
-}
+})
