From: =?utf-8?q?F=C3=A9lix_Baylac_Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: remove crypt
Date: Thu, 30 Mar 2023 10:23:35 +0000
Message-ID: <223895.patch.7a7b4e008f90@nixpkgs.nixlore.dev>
In-Reply-To: <223895@nixpkgs.nixlore.dev>
References: <223895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223895/commits/7a7b4e008f90e0e824f3109070c07603dcb1f2db
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4e300e071b97e1e3a6ba4d856cc65e5386366f6f disabled the libxcrypt "weak
cyphers". This somehow breaks the crypt hex library.

Luckily for us, upstream decided to get rid of crypt for unrelated
reasons. See https://git.pleroma.social/pleroma/pleroma/-/merge_requests/3847

This removal will be part of the next pleroma release. Until then,
let's cherry pick this specific commit to unblock the situation on our
side.

Fixes #223518
---
 pkgs/servers/pleroma/default.nix | 18 ++++++++++--------
 pkgs/servers/pleroma/mix.nix     | 14 --------------
 2 files changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index aac66d1e4251..7b4f8dc0d9e8 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -1,5 +1,5 @@
 { lib, beamPackages
-, fetchFromGitHub, fetchFromGitLab, fetchHex
+, fetchFromGitHub, fetchFromGitLab, fetchHex, fetchpatch
 , file, cmake
 , libxcrypt
 , nixosTests, writeText
@@ -17,6 +17,15 @@ beamPackages.mixRelease rec {
     rev = "v${version}";
     sha256 = "sha256-3iG2s7jVEnhq1kLLgtaHnFmLYBO2Xr5M5jjZfSNA9z4=";
   };
+
+  # TODO: Remove this patch for > 2.5.1
+  patches = [
+    (fetchpatch {
+      url = "https://git.pleroma.social/pleroma/pleroma/-/commit/5716654d127921d86b3aa8c9307ab9ac2ca6ab1b.patch";
+      sha256 = "sha256-dHU8Y9P6ppZ+w5zKV1zUOUysfAkjdFCqvHFApSYXSWY=";
+    })
+  ];
+
   stripDebug = false;
 
   mixNixDeps = import ./mix.nix {
@@ -161,13 +170,6 @@ beamPackages.mixRelease rec {
           cp ${cfgFile} config/config.exs
         '';
       };
-
-      crypt = let
-        version = prev.crypt.version;
-      in prev.crypt.override {
-        buildInputs = [ libxcrypt ];
-        postInstall = "mv $out/lib/erlang/lib/crypt-${version}/priv/{hex-source-crypt-${version},crypt}.so";
-      };
     });
   };
 
diff --git a/pkgs/servers/pleroma/mix.nix b/pkgs/servers/pleroma/mix.nix
index d3a07fe26696..e7b15e5e4f4c 100644
--- a/pkgs/servers/pleroma/mix.nix
+++ b/pkgs/servers/pleroma/mix.nix
@@ -281,19 +281,6 @@ let
       beamDeps = [ ecto ];
     };
 
-    crypt = buildRebar3 rec {
-      name = "crypt";
-      version = "1.0.1";
-
-      src = fetchHex {
-        pkg = "${name}";
-        version = "${version}";
-        sha256 = "10ir7nsa0dkn5jr0w9x2m38jc73aym7llz2pnkwxk9f747izz3cn";
-      };
-
-      beamDeps = [];
-    };
-
     custom_base = buildMix rec {
       name = "custom_base";
       version = "0.2.1";
@@ -1673,4 +1660,3 @@ let
     };
   };
 in self
-
