From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] np2kai: Fix Darwin build
Date: Fri, 20 May 2022 09:29:08 +0000
Message-ID: <173739.patch.cbd645f4ac9f@nixpkgs.nixlore.dev>
In-Reply-To: <173739@nixpkgs.nixlore.dev>
References: <173739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173739/commits/cbd645f4ac9f05e91e763740c625337d73592b39
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/np2kai/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/emulators/np2kai/default.nix b/pkgs/applications/emulators/np2kai/default.nix
index 0ed47af8f5bf..dd5e53967c01 100644
--- a/pkgs/applications/emulators/np2kai/default.nix
+++ b/pkgs/applications/emulators/np2kai/default.nix
@@ -156,6 +156,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # TODO Remove when bumping past rev22
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
+
   buildPhase = optionalString enableSDL ''
     cd sdl2
     for mkfile in ${sdlMakefiles}; do
