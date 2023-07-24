From: "matt" <gnumber13@e.mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alsa-scarlet-gui: light refactoring Done some light refactoring for better consitence in the code.
Date: Mon, 24 Jul 2023 23:12:51 +0000
Message-ID: <245260.patch.cc5349fbb399@nixpkgs.nixlore.dev>
In-Reply-To: <245260@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260/commits/cc5349fbb3997a9e97379ca96c59ab1b29244179
X-GitHub-Login: inyourfoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/alsa-scarlett-gui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
index 2a70103b55c4..91ba81d892c8 100644
--- a/pkgs/applications/audio/alsa-scarlett-gui/default.nix
+++ b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ gtk4 alsa-lib ];
   postInstall = ''
       substituteInPlace $out/share/applications/vu.b4.${pname}.desktop \
-        --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/alsa-scarlett-gui" \
-        --replace "Icon=alsa-scarlett-gui" "Icon=$out/share/icons/hicolor/256x256/apps/alsa-scarlett-gui.png"
+        --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/${pname}" \
+        --replace "Icon=alsa-scarlett-gui" "Icon=$out/share/icons/hicolor/256x256/apps/${pname}.png"
   '';
 
   # causes redefinition of _FORTIFY_SOURCE
