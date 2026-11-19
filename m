From: "rawquartz" <rawquartz@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmaf: 3.0.0 -> 3.2.1
Date: Thu, 19 Nov 2026 23:47:09 +0000
Message-ID: <590669.patch.eeec3a89f542@nixpkgs.nixlore.dev>
In-Reply-To: <590669@nixpkgs.nixlore.dev>
References: <590669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590669/commits/eeec3a89f5420d1c7c25c806144584d0d06df8ab
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119234709.oAiKG9fsf31vcofUtzBdAG9_P-CX7G_wWnhCegRh8xM@z>

Changelogs:
- https://github.com/Netflix/vmaf/releases/tag/v3.1.0
- https://github.com/Netflix/vmaf/releases/tag/v3.2.0
- https://github.com/Netflix/vmaf/releases/tag/v3.2.1

Fix `xxd.nix` to accept both `xxd --include` and `xxd -i`, since
upstream changed their invocation from `xxd --include` to `xxd -i`.

Patch `meson.build` project version (now `3.2.1`), since upstream didn't
bump it when tagging `v3.2.1`. Replacing the old FreeBSD
`_XOPEN_SOURCE=600` substitution (was removed upstream).

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/li/libvmaf/package.nix | 11 ++++++-----
 pkgs/by-name/li/libvmaf/xxd.nix     |  6 +++---
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
index 622cb415a2bf7..8adff0b607acf 100644
--- a/pkgs/by-name/li/libvmaf/package.nix
+++ b/pkgs/by-name/li/libvmaf/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvmaf";
-  version = "3.0.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "netflix";
     repo = "vmaf";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6mwU2so1YM2pyWkJbDHVl443GgWtQazbBv3gTMBq5NA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kypmbtIOHCu9Hd09TugPbbOA9O4LkBqzqRK9el1ncwo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libvmaf";
@@ -33,8 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-    substituteInPlace meson.build --replace-fail '_XOPEN_SOURCE=600' '_XOPEN_SOURCE=700'
+  # Upstream didn't bump project version (v3.2.1 tag)
+  postPatch = ''
+    substituteInPlace meson.build --replace-fail "version : '3.2.0'" "version : '3.2.1'"
   '';
 
   env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
diff --git a/pkgs/by-name/li/libvmaf/xxd.nix b/pkgs/by-name/li/libvmaf/xxd.nix
index d33517f3a0424..ff6310c5d87ce 100644
--- a/pkgs/by-name/li/libvmaf/xxd.nix
+++ b/pkgs/by-name/li/libvmaf/xxd.nix
@@ -1,10 +1,10 @@
-# Minimal `xxd --include` replacement for embedding binary files as C arrays.
+# Minimal `xxd -i` (`xxd --include`) replacement for embedding binary files as C arrays.
 # Used instead of tinyxxd to avoid ~22k rebuilds via libaom -> ffmpeg -> everything.
 { writeShellScriptBin }:
 
 writeShellScriptBin "xxd" ''
-  if [ "$1" != "--include" ]; then
-    echo "xxd: only --include mode is supported" >&2
+  if [ "$1" != "-i" ] && [ "$1" != "--include" ]; then
+    echo "xxd: only -i/--include mode is supported" >&2
     exit 1
   fi
   input="$2"
