From: "pinkcreeper100" <35699052+pinkcreeper100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findex: 0.7.1 -> 0.7.2
Date: Wed, 01 Mar 2023 18:37:44 +0000
Message-ID: <219032.patch.d5454fd3fa6b@nixpkgs.nixlore.dev>
In-Reply-To: <219032@nixpkgs.nixlore.dev>
References: <219032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219032/commits/d5454fd3fa6b7ce5fb770825c5aafdf0d785ee7c
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/findex/default.nix | 33 +++++++++++++++++------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/findex/default.nix b/pkgs/applications/misc/findex/default.nix
index 1736c349f3a2..d98969c2bfc1 100644
--- a/pkgs/applications/misc/findex/default.nix
+++ b/pkgs/applications/misc/findex/default.nix
@@ -1,32 +1,49 @@
-{ lib, fetchFromGitHub, rustPlatform, pkg-config, keybinder3, gtk3 }:
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, wrapGAppsHook
+, atk
+, cairo
+, gdk-pixbuf
+, glib
+, gtk3
+, pango
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "findex";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "mdgaziur";
-    repo = pname;
+    repo = "Findex";
     rev = "v${version}";
-    hash = "sha256-KaT6lEbrUelv/f9bIBW4bSCuExFu4b7XI7hcrO4mD0M=";
+    hash = "sha256-XsLkQZq1uOJTCF2f8Ym4KZPZhlJZD261IAkkt68/Lbw=";
   };
 
-  cargoHash = "sha256-7A+EF88DJrgsKPOJt2xaBnWSMkyhpFImyZmnHcyp+Dw=";
+  cargoHash = "sha256-yHjP1+o8S6Eq2La0Ev3dK5xZxnAlGNy3zuX3IQoIX1M=";
 
   nativeBuildInputs = [
     pkg-config
+    wrapGAppsHook
   ];
 
   buildInputs = [
+    atk
+    cairo
+    gdk-pixbuf
+    glib
     gtk3
-    keybinder3
+    pango
   ];
 
   meta = with lib; {
     description = "Highly customizable application finder written in Rust and uses Gtk3";
-    homepage = "https://github.com/mdgaziur/findex";
+    homepage = "https://github.com/mdgaziur/Findex";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = [ maintainers.pinkcreeper100 ];
+    badPlatforms = [ "aarch64-darwin" "x86-64-darwin" ];
+    maintainers = with maintainers; [ pinkcreeper100 ];
   };
 }
