From: "matt" <gnumber13@e.mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] alsa-scarlett-gui: light refactoring
Date: Mon, 24 Jul 2023 23:12:53 +0000
Message-ID: <245260.patch.6966289136de@nixpkgs.nixlore.dev>
In-Reply-To: <245260@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260/commits/6966289136de3611901c34d5b227d0843806e3d7
X-GitHub-Login: inyourfoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/alsa-scarlett-gui/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
index 3673549ebb7b..fec5cd304476 100644
--- a/pkgs/applications/audio/alsa-scarlett-gui/default.nix
+++ b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
@@ -26,8 +26,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gtk4 alsa-lib ];
   postInstall = ''
       substituteInPlace $out/share/applications/vu.b4.${pname}.desktop \
-        --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/${pname}" \
-        --replace "Icon=alsa-scarlett-gui" "Icon=${pname}"
+        --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/${pname}"
   '';
 
   # causes redefinition of _FORTIFY_SOURCE
