From: "mirrorwitch" <mirrorwitch@transmom.love>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lolcat-rs: use fetchCrate (thx @xfix)
Date: Sun, 01 Oct 2023 21:10:09 +0000
Message-ID: <258479.patch.2350e5bc17fb@nixpkgs.nixlore.dev>
In-Reply-To: <258479@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479/commits/2350e5bc17fb794a568f4188c41992a77dc2fa57
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lolcat-rs/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/lolcat-rs/default.nix b/pkgs/tools/misc/lolcat-rs/default.nix
index 28934fe24a82..3b2e18fde1e2 100644
--- a/pkgs/tools/misc/lolcat-rs/default.nix
+++ b/pkgs/tools/misc/lolcat-rs/default.nix
@@ -1,14 +1,13 @@
-{ lib, fetchgit, rustPlatform }:
+{ lib, fetchCrate, rustPlatform }:
 
 rustPlatform.buildRustPackage rec {
   pname = "lolcat-rs";
   version = "1.5.0";
 
-  src = fetchgit {
-    # owner = "ur0";
-    url = "https://github.com/ur0/lolcat.git";
-    rev = "9621f625e1d4e7b3294facdc7a2c1cf866af722e";
-    hash = "sha256-zy8BD2F49H5jdHxMMlqUJQkHePkrApRL088xC79oP5g=";
+  src = fetchCrate {
+    crateName = "lolcat";
+    inherit version;
+    hash = "sha256-RVYmBfF9BlS9WSBcnptlgZ2nF7b7NC+58cZMHVX7SxQ=";
   };
 
   cargoHash = "sha256-hfcQsB4c+0/BmAV7Q0NUcGjedc35teDGRv5fDyyvp2c=";
