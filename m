From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] direvent: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:56:49 +0000
Message-ID: <601507.patch.04795b167b78@nixpkgs.nixlore.dev>
In-Reply-To: <601507@nixpkgs.nixlore.dev>
References: <601507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601507/commits/04795b167b78d5844fdfce8dba9a91b630f0368c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direvent/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/di/direvent/package.nix b/pkgs/by-name/di/direvent/package.nix
index c7ad63aa944e..39c9f4089c8c 100644
--- a/pkgs/by-name/di/direvent/package.nix
+++ b/pkgs/by-name/di/direvent/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  libintl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,12 +20,19 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-nonosleep-if-clock-nanosleep-not-available.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     # The nanosleep patch about modifies configure.ac so we use autoreconfHook.
     # We should be able to remove this when we drop the nanosleep patch.
     autoreconfHook
   ];
 
+  buildInputs = [
+    libintl # NLS where libc has no gettext
+  ];
+
   meta = {
     description = "Directory event monitoring daemon";
     mainProgram = "direvent";
