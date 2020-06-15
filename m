From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] woeusb: build with wxGTK3-gtk3
Date: Mon, 15 Jun 2020 23:52:11 +0000
Message-ID: <90551.patch.36ced2368283@nixpkgs.nixlore.dev>
In-Reply-To: <90551@nixpkgs.nixlore.dev>
References: <90551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90551/commits/36ced23682834f7e4986b6de8894a71d2e64cfd4
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/woeusb/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/woeusb/default.nix b/pkgs/tools/misc/woeusb/default.nix
index 4c235b4866f2..621ba2121b29 100644
--- a/pkgs/tools/misc/woeusb/default.nix
+++ b/pkgs/tools/misc/woeusb/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, autoreconfHook, makeWrapper
 , coreutils, dosfstools, findutils, gawk, gnugrep, grub2_light, ncurses, ntfs3g, parted, p7zip, utillinux, wget
-, wxGTK30 }:
+, wxGTK30-gtk3, gsettings_desktop_schemas }:
 
 stdenv.mkDerivation rec {
   version = "3.3.1";
@@ -16,7 +16,10 @@ stdenv.mkDerivation rec {
   patches = [ ./remove-workaround.patch ];
 
   nativeBuildInputs = [ autoreconfHook makeWrapper ];
-  buildInputs = [ wxGTK30 ];
+
+  buildInputs = [ wxGTK30-gtk3 gsettings_desktop_schemas ];
+
+  enableParallelBuilding = true;
 
   postPatch = ''
     # Emulate version smudge filter (see .gitattributes, .gitconfig).
