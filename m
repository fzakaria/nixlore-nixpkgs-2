From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harfbuzz: add flag to correctly install CMake files
Date: Tue, 08 Aug 2023 16:19:26 +0000
Message-ID: <247963.patch.d397339905d9@nixpkgs.nixlore.dev>
In-Reply-To: <247963@nixpkgs.nixlore.dev>
References: <247963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247963/commits/d397339905d9529343e6dfeb750dd80dbe4af9e2
X-GitHub-Login: dblsaiko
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
index 147a2a3e39dc..ee02ae09366c 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
     (lib.mesonEnable "graphite" withGraphite2)
     (lib.mesonEnable "icu" withIcu)
     (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonOption "cmakepackagedir" "${placeholder "dev"}/lib/cmake")
   ];
 
   depsBuildBuild = [
