From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] szyszka: 2.0.0 -> 3.0.0
Date: Wed, 06 Sep 2023 14:01:32 +0000
Message-ID: <253633.patch.f50963bbfa15@nixpkgs.nixlore.dev>
In-Reply-To: <253633@nixpkgs.nixlore.dev>
References: <253633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253633/commits/f50963bbfa159257733ed1d87290801e822ecf89
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/szyszka/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/szyszka/default.nix b/pkgs/tools/misc/szyszka/default.nix
index 61bc41b269ba..58d839acf078 100755
--- a/pkgs/tools/misc/szyszka/default.nix
+++ b/pkgs/tools/misc/szyszka/default.nix
@@ -7,24 +7,26 @@
 , pango
 , atk
 , gdk-pixbuf
-, gtk3
+, gtk4
+, wrapGAppsHook
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "szyszka";
-  version = "2.0.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "qarmin";
-    repo = pname;
+    repo = "szyszka";
     rev = version;
-    sha256 = "sha256-TQwDvkWWlk09kVVaVI56isJi+X9UXWnoz+2PVyK9BGc=";
+    hash = "sha256-LkXGKDFKaY+mg53ZEO4h2br/4eRle/QbSQJTVEMpAoY=";
   };
 
-  cargoSha256 = "sha256-2uyMA2nIOPkc5+qImFn3eUVq2AxHu3Xj91TpkKswjao=";
+  cargoHash = "sha256-WJR1BogNnQoZeOt5yBFzjYNZS8OmE84R1FbQpHTb7V0=";
 
   nativeBuildInputs = [
     pkg-config
+    wrapGAppsHook
   ];
 
   buildInputs = [
@@ -33,13 +35,13 @@ rustPlatform.buildRustPackage rec {
     pango
     atk
     gdk-pixbuf
-    gtk3
+    gtk4
   ];
 
   meta = with lib; {
     description = "A simple but powerful and fast bulk file renamer";
     homepage = "https://github.com/qarmin/szyszka";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ kranzes ];
   };
 }
