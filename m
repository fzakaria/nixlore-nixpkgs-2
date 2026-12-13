From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: add missing getconf test dependency
Date: Sun, 13 Dec 2026 05:33:48 +0000
Message-ID: <601700.patch.55eff7a30a0f@nixpkgs.nixlore.dev>
In-Reply-To: <601700@nixpkgs.nixlore.dev>
References: <601700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601700/commits/55eff7a30a0fe87ba99a98fca491d4621375101b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/tools/misc/patchelf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 783c72f97050..e4d36be29ae8 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  getconf,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # fails 8 out of 24 tests, problems when loading libc.so.6
   doCheck = stdenv.name == "stdenv-linux";
+  nativeCheckInputs = [ getconf ];
 
   __structuredAttrs = true;
 
