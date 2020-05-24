From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] Remove unnided postFixup
Date: Sun, 24 May 2020 10:52:10 +0000
Message-ID: <88767.patch.fa88c7e933aa@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/fa88c7e933aa0f235bafff746fc5b7d3049b5943
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/squeekboard/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index 92669edde3b8..a226db8ee3f7 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -69,12 +69,6 @@ rustPlatform.buildRustPackage rec {
   checkPhase = null;
   installPhase = null;
 
-  postFixup = ''
-    # Substitute the placeholder created by desktop-in.patch
-    substituteInPlace "$out/share/applications/sm.puri.Squeekboard.desktop" \
-        --replace "@bindir@" "$out/bin"
-  '';
-
   meta = with stdenv.lib; {
     description = "Squeekboard is a virtual keyboard supporting Wayland";
     homepage = "https://source.puri.sm/Librem5/squeekboard";
