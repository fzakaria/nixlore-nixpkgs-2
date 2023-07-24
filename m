From: "matt" <gnumber13@e.mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] alsa-scarlett-gui: Change icons path back to relative in desktop entry file
Date: Mon, 24 Jul 2023 23:12:52 +0000
Message-ID: <245260.patch.982eba69575d@nixpkgs.nixlore.dev>
In-Reply-To: <245260@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260/commits/982eba69575da9f72d704a6633c36943ad74b166
X-GitHub-Login: inyourfoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/alsa-scarlett-gui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
index 91ba81d892c8..3673549ebb7b 100644
--- a/pkgs/applications/audio/alsa-scarlett-gui/default.nix
+++ b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
       substituteInPlace $out/share/applications/vu.b4.${pname}.desktop \
         --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/${pname}" \
-        --replace "Icon=alsa-scarlett-gui" "Icon=$out/share/icons/hicolor/256x256/apps/${pname}.png"
+        --replace "Icon=alsa-scarlett-gui" "Icon=${pname}"
   '';
 
   # causes redefinition of _FORTIFY_SOURCE
