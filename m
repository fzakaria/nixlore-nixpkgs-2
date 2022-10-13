From: "sioodmy" <sioodmy@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todo: 2.4 -> 2.5
Date: Thu, 13 Oct 2022 13:14:14 +0000
Message-ID: <195810.patch.d531caf2b30e@nixpkgs.nixlore.dev>
In-Reply-To: <195810@nixpkgs.nixlore.dev>
References: <195810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195810/commits/d531caf2b30e2adf089e5c5dd011f5405786dff0
X-GitHub-Login: sioodmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/todo/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/todo/default.nix b/pkgs/tools/misc/todo/default.nix
index c11961d0c429..dc63a1c04b6a 100644
--- a/pkgs/tools/misc/todo/default.nix
+++ b/pkgs/tools/misc/todo/default.nix
@@ -1,30 +1,21 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, stdenv
-, openssl
-}:
+{ lib, rustPlatform, fetchFromGitHub, pkg-config, stdenv, openssl }:
 
 rustPlatform.buildRustPackage rec {
   pname = "todo";
-  version = "2.4";
+  version = "2.5";
 
   src = fetchFromGitHub {
     owner = "sioodmy";
     repo = "todo";
     rev = version;
-    sha256 = "Z3kaCNZyknNHkZUsHARYh3iWWR+v//JhuYoMIrq54Wo=";
+    sha256 = "oyRdXvVnCfdFM8lI1eCDHHYNWcJc0Qg0TKxQXUqNo40=";
   };
 
-  cargoSha256 = "82xB+9kiLBwCE6yC3tlmgzJJgA1cMDq6Mjc48GBZ9B8=";
+  cargoSha256 = "B0tecuBx/FFQokhfI6+xpppyG5DD8WS2+MkmPaZfMhI=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
-  preFixup = ''
-    mv $out/bin/todo-bin $out/bin/todo
-  '';
   meta = with lib; {
     description = "Simple todo cli program written in rust";
     homepage = "https://github.com/sioodmy/todo";
