From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harfbuzz: add flag to correctly install CMake files
Date: Mon, 17 Jul 2023 06:21:54 +0000
Message-ID: <243918.patch.937e75bef5d2@nixpkgs.nixlore.dev>
In-Reply-To: <243918@nixpkgs.nixlore.dev>
References: <243918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243918/commits/937e75bef5d2357aefbad48bb142ffbdd4dacdac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to how we already set -DKDE_INSTALL_CMAKEPACKAGEDIR in CMake
builds, Harfbuzz now uses -Dcmakepackagedir to correctly handle both
Nixpkgs split outputs and relocatable installations.

See https://github.com/harfbuzz/harfbuzz/pull/4370.
---
 pkgs/development/libraries/harfbuzz/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 83320c0bbc41..6ff7fe7f5485 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "graphite" withGraphite2)
     (lib.mesonEnable "icu" withIcu)
     (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonOption "cmakepackagedir" "${placeholder "dev"}/lib/cmake")
   ];
 
   depsBuildBuild = [
