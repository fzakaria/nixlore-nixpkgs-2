From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uqm: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:02:57 +0000
Message-ID: <601511.patch.c87f86473f7b@nixpkgs.nixlore.dev>
In-Reply-To: <601511@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511/commits/c87f86473f7bda6688440a81e701daf38f60fd4c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uq/uqm/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/uq/uqm/package.nix b/pkgs/by-name/uq/uqm/package.nix
index 82bd61c48c59..9fa3a8663686 100644
--- a/pkgs/by-name/uq/uqm/package.nix
+++ b/pkgs/by-name/uq/uqm/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchFromGitHub,
   pkg-config,
+  bashNonInteractive,
   libGLU,
   libGL,
   SDL2,
@@ -76,8 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "RM087H6VabQRettNd/FSKJCXJWYmc5GuCWMUhdIx2Lk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
+    bashNonInteractive # Shebang of uqm
     SDL2
     libpng
     libvorbis
@@ -108,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i -e '/^#/s/_STRINGS_H/_UQM_STRINGS_H/g' src/uqm/comm/*/strings.h
     # See https://github.com/NixOS/nixpkgs/pull/93560
     sed -i -e 's,/tmp/,$TMPDIR/,' build/unix/config_functions
+    # Host sdl2-config, which is not on PATH with strictDeps
+    substituteInPlace build/unix/config_proginfo_host \
+      --replace-fail "sdl2-config" "${lib.getExe' (lib.getDev SDL2) "sdl2-config"}"
   '';
 
   # uqm has a 'unique' build system with a root script incidentally called
