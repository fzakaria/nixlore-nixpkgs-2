From: "Patrick O'Doherty" <p@trickod.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update looking-glass-client to B2-rc2
Date: Wed, 01 Jul 2020 18:45:59 +0000
Message-ID: <91969.patch.7cbf230083db@nixpkgs.nixlore.dev>
In-Reply-To: <91969@nixpkgs.nixlore.dev>
References: <91969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91969/commits/7cbf230083dbc1cc3fb3195563c3352335851c15
X-GitHub-Login: patrickod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Set looking-glass-client version to B2-rc2.
* Add libXi dependency to address compilation exception
* Update fetchFromGitHub to fetch submodules introduced in recent versions.
---
 .../virtualization/looking-glass-client/default.nix      | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index a0ec55dd895b..5eb8bf17793b 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -1,18 +1,19 @@
 { stdenv, fetchFromGitHub, fetchpatch
 , cmake, pkgconfig, SDL2, SDL, SDL2_ttf, openssl, spice-protocol, fontconfig
 , libX11, freefont_ttf, nettle, libconfig, wayland, libpthreadstubs, libXdmcp
-, libXfixes, libbfd
+, libXfixes, libbfd, libXi
 }:
 
 stdenv.mkDerivation rec {
   pname = "looking-glass-client";
-  version = "B1";
+  version = "B2-rc2";
 
   src = fetchFromGitHub {
     owner = "gnif";
     repo = "LookingGlass";
     rev = version;
-    sha256 = "0vykv7yjz4fima9d82m83acd8ab72nq4wyzyfs1c499i27wz91ia";
+    sha256 = "0xcnvn7b621sxzld53csrm257agz5bizxl4bnjqwx8djpj0yhv6x";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ pkgconfig ];
@@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     SDL SDL2 SDL2_ttf openssl spice-protocol fontconfig
     libX11 freefont_ttf nettle libconfig wayland libpthreadstubs
-    libXdmcp libXfixes libbfd cmake
+    libXdmcp libXfixes libbfd cmake libXi
   ];
 
   enableParallelBuilding = true;
