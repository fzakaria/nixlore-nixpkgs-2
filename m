From: "roy" <a365039311@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix x11docker dependencies
Date: Tue, 04 Apr 2023 22:32:05 +0000
Message-ID: <224723.patch.6f64bb9f3bb7@nixpkgs.nixlore.dev>
In-Reply-To: <224723@nixpkgs.nixlore.dev>
References: <224723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224723/commits/6f64bb9f3bb75d36ddda565e5263ad048f9a3b67
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/x11docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/x11docker/default.nix b/pkgs/applications/virtualization/x11docker/default.nix
index f6612f3d9aea..7c71092bc076 100644
--- a/pkgs/applications/virtualization/x11docker/default.nix
+++ b/pkgs/applications/virtualization/x11docker/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, nx-libs, xorg, getopt, gnugrep, gawk, ps, mount, iproute2 }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, nx-libs, xorg, getopt, gnugrep, gawk, ps, mount, iproute2,python3, jq, xorg.libxcvt, wmctrl, xdotool, xclip, xpra }:
 stdenv.mkDerivation rec {
   pname = "x11docker";
   version = "7.6.0";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -D x11docker "$out/bin/x11docker";
     wrapProgram "$out/bin/x11docker" \
-      --prefix PATH : "${lib.makeBinPath [ getopt gnugrep gawk ps mount iproute2 nx-libs xorg.xdpyinfo xorg.xhost xorg.xinit ]}"
+      --prefix PATH : "${lib.makeBinPath [ getopt gnugrep gawk ps mount iproute2 nx-libs xorg.xdpyinfo xorg.xhost xorg.xinit python3 jq xorg.libxcvt wmctrl xdotool  xclip xpra ]}"
   '';
 
   meta = {
