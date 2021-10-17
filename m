From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snis: fix SDL2 wayland issue
Date: Sun, 17 Oct 2021 22:25:26 +0000
Message-ID: <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
In-Reply-To: <142034@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034/commits/2c3ee22239179390941c4b4eb83c76e2cafa2e6b
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/snis/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/snis/default.nix b/pkgs/games/snis/default.nix
index 93cc99388427..ed09ed46eff5 100644
--- a/pkgs/games/snis/default.nix
+++ b/pkgs/games/snis/default.nix
@@ -8,6 +8,7 @@
 , libpng
 , libvorbis
 , SDL2
+, makeWrapper
 , lua5_2
 , glew
 , openssl
@@ -44,7 +45,7 @@ stdenv.mkDerivation {
       --replace "/bin/rm" "${coreutils}/bin/rm"
   '';
 
-  nativeBuildInputs = [ pkg-config openscad ];
+  nativeBuildInputs = [ pkg-config openscad makeWrapper ];
   buildInputs = [ coreutils portaudio libbsd libpng libvorbis SDL2 lua5_2 glew openssl picotts sox alsa-utils libopus ];
 
   postBuild = ''
@@ -57,6 +58,8 @@ stdenv.mkDerivation {
     cp -R share $out/share
     cp -R bin $out/bin
     cp snis_launcher $out/bin/
+    # without this, snis_client crashes on Wayland
+    wrapProgram $out/bin/snis_client --set SDL_VIDEODRIVER x11
     runHook postInstall
   '';
 
