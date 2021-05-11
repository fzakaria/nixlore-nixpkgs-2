From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/gdcm/default.nix
Date: Tue, 11 May 2021 22:31:26 +0000
Message-ID: <122654.patch.e11b3b8b9030@nixpkgs.nixlore.dev>
In-Reply-To: <122654@nixpkgs.nixlore.dev>
References: <122654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122654/commits/e11b3b8b9030f2a00f09b11acd2e95bcf3eeefcf
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdcm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index 9657b86947dd..86d80a529d59 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -34,9 +34,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = lib.optional enableVTK [
+  buildInputs = lib.optionals enableVTK [
     vtk
-  ] ++ lib.optional stdenv.isDarwin [
+  ] ++ lib.optionals stdenv.isDarwin [
     ApplicationServices
     Cocoa
   ] ++ lib.optionals enablePython [ swig python ];
