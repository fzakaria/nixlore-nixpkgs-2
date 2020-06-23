From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bschaffl: 0.2 -> 0.3
Date: Tue, 23 Jun 2020 08:36:30 +0000
Message-ID: <91341.patch.d1ac4a71f8a6@nixpkgs.nixlore.dev>
In-Reply-To: <91341@nixpkgs.nixlore.dev>
References: <91341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91341/commits/d1ac4a71f8a684c2d88446cc7f650bfde0e8a627
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bschaffl/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/bschaffl/default.nix b/pkgs/applications/audio/bschaffl/default.nix
index b70ad3b55ec8..de8e55a95453 100644
--- a/pkgs/applications/audio/bschaffl/default.nix
+++ b/pkgs/applications/audio/bschaffl/default.nix
@@ -1,26 +1,26 @@
-{ stdenv, fetchFromGitHub, xorg, cairo, lv2, pkgconfig }:
+{ stdenv, fetchFromGitHub, pkg-config, cairo, libX11, lv2 }:
 
 stdenv.mkDerivation rec {
-  pname = "BSchaffl";
-  version = "0.2";
+  pname = "bschaffl";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "sjaehn";
     repo = pname;
     rev = version;
-    sha256 = "1q6x9aml6dbbxddh06d5xvzbdvkcz7dkwv14a81rc91niwl0c07r";
+    sha256 = "1pcch7j1wgsb77mjy58hl3z43p83dv0vcmyh129m9k216b09gy29";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    xorg.libX11 cairo lv2
-  ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ cairo libX11 lv2 ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     homepage = "https://github.com/sjaehn/BSchaffl";
-    description = "Pattern-controlled MIDI amp & time stretch (experimental)";
+    description = "Pattern-controlled MIDI amp & time stretch LV2 plugin";
     maintainers = [ maintainers.magnetophon ];
     platforms = platforms.linux;
     license = licenses.gpl3;
