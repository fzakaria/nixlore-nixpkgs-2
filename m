From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Fri, 27 Jan 2023 02:38:46 +0000
Message-ID: <212883.patch.a9cf7e78ab65@nixpkgs.nixlore.dev>
In-Reply-To: <212883@nixpkgs.nixlore.dev>
References: <212883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212883/commits/a9cf7e78ab65d39791194da7e4bbb214d6101f01
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Colin Arnott <github@urandom.co.uk>
---
 pkgs/misc/drivers/epson-201202w/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
index 69bc18a9316f..fb270a878fec 100644
--- a/pkgs/misc/drivers/epson-201202w/default.nix
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     chmod +x configure
   '';
+  
   ldflags = [
     "-Wl"
     "--no-as-needed"
@@ -69,7 +70,7 @@ stdenv.mkDerivation rec {
           drivers = [ pkgs.epson-201202w ];
         };
     '';
-    license = with licenses; [ lgpl21 epson ];
+    license = with licenses; [ epson lgpl21 ];
     platforms = with platforms; linux ++ darwin;
     maintainers = with maintainers; [ nphilou ];
   };
