From: "Baitinq" <30861839+Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smart-wallpaper: unstable-2022-09-01 -> unstable-2022-09-15
Date: Thu, 15 Sep 2022 20:23:40 +0000
Message-ID: <191381.patch.bc57bb863039@nixpkgs.nixlore.dev>
In-Reply-To: <191381@nixpkgs.nixlore.dev>
References: <191381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191381/commits/bc57bb863039745d6cfcfb9179591229ef194f05
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/smart-wallpaper/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/X11/smart-wallpaper/default.nix b/pkgs/tools/X11/smart-wallpaper/default.nix
index 20779e6e07b9..2ddece833149 100644
--- a/pkgs/tools/X11/smart-wallpaper/default.nix
+++ b/pkgs/tools/X11/smart-wallpaper/default.nix
@@ -5,17 +5,18 @@
 , xdpyinfo
 , killall
 , xwinwrap
+, swaybg
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "smart-wallpaper";
-  version = "unstable-2022-09-01";
+  version = "unstable-2022-09-15";
 
   src = fetchFromGitHub {
     owner = "Baitinq";
     repo = "smart-wallpaper";
-    rev = "d175695d3485fb14144c1908eb3569b20caa6ba5";
-    sha256 = "sha256-cFgvuntdKPzdQJ7xE2DIT+aNAazocIhM6BBbcQOlryU=";
+    rev = "a23e6ed658342a405544ebe055ec1ac2fd464484";
+    sha256 = "sha256-IymFjyfqNycTLalZBiqmjJP5U6AFefe9BSWn3Mpoz4c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -23,7 +24,7 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     install -Dm755 -t $out/bin smart-wallpaper
     wrapProgram $out/bin/smart-wallpaper \
-      --prefix PATH : ${lib.makeBinPath [ xdpyinfo killall xwinwrap ]}
+      --prefix PATH : ${lib.makeBinPath [ xdpyinfo killall xwinwrap swaybg ]}
   '';
 
   meta = with lib; {
