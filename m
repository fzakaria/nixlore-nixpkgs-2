From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tev: remove unnecessary patching
Date: Thu, 03 Feb 2022 07:13:19 +0000
Message-ID: <157949.patch.74bfd16b0f58@nixpkgs.nixlore.dev>
In-Reply-To: <157949@nixpkgs.nixlore.dev>
References: <157949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157949/commits/74bfd16b0f58b751165746d988caf11c402225ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

substituteStream(): WARNING: pattern '/usr/' doesn't match anything in file 'CMakeLists.txt'
---
 pkgs/applications/graphics/tev/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/graphics/tev/default.nix b/pkgs/applications/graphics/tev/default.nix
index b00487091776..7a5dde82f16a 100644
--- a/pkgs/applications/graphics/tev/default.nix
+++ b/pkgs/applications/graphics/tev/default.nix
@@ -21,11 +21,6 @@ stdenv.mkDerivation rec {
 
   dontWrapGApps = true; # We also need zenity (see below)
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "/usr/" "''${out}/"
-  '';
-
   cmakeFlags = [
     "-DTEV_DEPLOY=1" # Only relevant not to append "dev" to the version
   ];
