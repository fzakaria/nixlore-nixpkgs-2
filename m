From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-emoji.blobs_gg: convert to stdenvNoCC.mkDerivation
Date: Sun, 28 May 2023 22:45:41 +0000
Message-ID: <234701.patch.91aa9d22480a@nixpkgs.nixlore.dev>
In-Reply-To: <234701@nixpkgs.nixlore.dev>
References: <234701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234701/commits/91aa9d22480aefc16cef85590f16b313bf90a46f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/emoji/blobs_gg.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/akkoma/emoji/blobs_gg.nix b/pkgs/servers/akkoma/emoji/blobs_gg.nix
index 57d586d71780..0e6ab5c0d90c 100644
--- a/pkgs/servers/akkoma/emoji/blobs_gg.nix
+++ b/pkgs/servers/akkoma/emoji/blobs_gg.nix
@@ -1,15 +1,29 @@
-{ lib, fetchzip }:
+{ lib, stdenvNoCC, fetchurl, unzip }:
 
 let
   rev = "e764ba00b9c34524e3ff3ffd19a44fa2a5c296a5";
-in fetchzip {
+in
+stdenvNoCC.mkDerivation {
   pname = "blobs.gg";
   version = "unstable-2019-07-24";
 
-  url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";
-  hash = "sha256-dnOwW93xTyJKRnYgvPgsqZHNWod4y80aNhBSVKNk6do=";
+  src = fetchurl {
+    url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";
+    hash = "sha256-OhLzoYFnjVs1hKYglUEbDWCjNRGBNZENh5kg+K3lpX8=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp *.png LICENSE $out
 
-  stripRoot = false;
+    runHook postInstall
+  '';
 
   meta = with lib; {
     description = "Blob emoji from blobs.gg repacked as APNG";
