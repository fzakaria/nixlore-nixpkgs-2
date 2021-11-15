From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocketchat-desktop: 3.5.7 -> 3.6.0
Date: Mon, 15 Nov 2021 12:37:06 +0000
Message-ID: <146129.patch.2411e72fa4e0@nixpkgs.nixlore.dev>
In-Reply-To: <146129@nixpkgs.nixlore.dev>
References: <146129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146129/commits/2411e72fa4e0d7ce78bdb6dd14b2beb2a4b96013
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/rocketchat-desktop/default.nix        | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
index 4cf99c8f4aac..73886d1cc52a 100644
--- a/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
@@ -4,16 +4,17 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "rocketchat-desktop";
-  version = "3.5.7";
+  version = "3.6.0";
 
   src = fetchurl {
     url = "https://github.com/RocketChat/Rocket.Chat.Electron/releases/download/${version}/rocketchat_${version}_amd64.deb";
-    sha256 = "1ri8a60fsbqgq83f8wkyfnd59nqk4d0gpz1vanj54769zflpl71s";
+    sha256 = "1691mzg52hkvkzm4pvmjyc3n04ppxk36rjk7zxh8682ciszz9pl3";
   };
 
   nativeBuildInputs = [
     wrapGAppsHook #to fully work with gnome also needs programs.dconf.enable = true in your configuration.nix
   ];
+
   buildInputs = with pkgs; [
     gtk3
     stdenv.cc.cc
