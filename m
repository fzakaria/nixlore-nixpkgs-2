From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipboard-jh: 0.7.1 -> 0.8.0
Date: Sun, 11 Jun 2023 23:22:10 +0000
Message-ID: <237264.patch.81c64e5ab813@nixpkgs.nixlore.dev>
In-Reply-To: <237264@nixpkgs.nixlore.dev>
References: <237264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237264/commits/81c64e5ab81343b0d704ba8e371681bfd31105df
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/clipboard-jh/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/clipboard-jh/default.nix b/pkgs/tools/misc/clipboard-jh/default.nix
index c8cc8036e49a..e95535056b81 100644
--- a/pkgs/tools/misc/clipboard-jh/default.nix
+++ b/pkgs/tools/misc/clipboard-jh/default.nix
@@ -4,22 +4,22 @@
 , cmake
 , libffi
 , pkg-config
-, patchelf
 , wayland-protocols
 , wayland
 , xorg
 , darwin
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
   pname = "clipboard-jh";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "Slackadays";
     repo = "clipboard";
     rev = version;
-    hash = "sha256-RLb7R4BXnP7J5gX8hsE9yi6N3kezsutP1HqkmjR3yRs=";
+    hash = "sha256-1HWWrBI96znHctoMhQyO46Jmbg1jXPcvkDdwiWwp4KE=";
   };
 
   postPatch = ''
@@ -50,6 +50,8 @@ stdenv.mkDerivation rec {
     patchelf $out/bin/cb --add-rpath $out/lib
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Cut, copy, and paste anything, anywhere, all from the terminal";
     homepage = "https://github.com/Slackadays/clipboard";
