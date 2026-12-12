From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: fix CVE-2026-136918, CVE-2026-136919 and CVE-2026-142492
Date: Sat, 12 Dec 2026 21:23:31 +0000
Message-ID: <601541.patch.bba82b74e663@nixpkgs.nixlore.dev>
In-Reply-To: <601541@nixpkgs.nixlore.dev>
References: <601541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601541/commits/bba82b74e663e105e8f09486eb7f123eb8e0a085
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable got the fixes with the updates to 2.8.0 and 2.8.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fc/fceux/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 4cf042e1d37d..f53823f24b88 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -4,6 +4,7 @@
   SDL2,
   cmake,
   fetchFromGitHub,
+  fetchpatch2,
   ffmpeg,
   libx11,
   libxdmcp,
@@ -43,6 +44,27 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://github.com/TASEmulators/fceux/pull/834
     ./0001-cmake-fix-qt6-build-on-linux.patch
+    (fetchpatch2 {
+      name = "CVE-2026-136918.patch";
+      url = "https://github.com/TASEmulators/fceux/commit/d9132c2a37bf05e31b8a09f9ad938d46ff193bf1.patch?full_index=1";
+      hash = "sha256-yNdHgS3yDTdnDt5ydb/llpFA4B49xPLJArIMRaCJGGc=";
+    })
+    # Needed for the CVE-2026-136919 patch to apply
+    (fetchpatch2 {
+      name = "ines-read-raw-prg-chr-sizes.patch";
+      url = "https://github.com/TASEmulators/fceux/commit/183618a82200dab98abc7e185f78c1f45572a0ac.patch?full_index=1";
+      hash = "sha256-cAxUxs6abTzjBiTNbADoBB5wPGcqnlMjlj88rtdVkaU=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2026-136919.patch";
+      url = "https://github.com/TASEmulators/fceux/commit/98b5fb2ea4ec6284d2d5b0180e81f648f4f68f9c.patch?full_index=1";
+      hash = "sha256-PUGBdjag5a2lIXQgb5C2vwasNy784mWMex8USzn8ApY=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2026-142492.patch";
+      url = "https://github.com/TASEmulators/fceux/commit/245b4190453a47e76814227facba320531cf0c51.patch?full_index=1";
+      hash = "sha256-yevlW6H+WUuizkDSrN2zvLLiGhvDQRD3WUQPM7aXnco=";
+    })
   ];
 
   nativeBuildInputs = [
