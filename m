From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feishin: fix darwin build
Date: Sat, 29 Jul 2023 13:15:40 +0000
Message-ID: <246043.patch.e571bb68fdba@nixpkgs.nixlore.dev>
In-Reply-To: <246043@nixpkgs.nixlore.dev>
References: <246043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246043/commits/e571bb68fdba3b890e40794f5558caec88a8df4d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it still needs to be modified to actually work with darwin.
---
 pkgs/applications/audio/feishin/darwin.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/feishin/darwin.nix b/pkgs/applications/audio/feishin/darwin.nix
index cd486ea430c6..b8b28f476821 100644
--- a/pkgs/applications/audio/feishin/darwin.nix
+++ b/pkgs/applications/audio/feishin/darwin.nix
@@ -1,6 +1,8 @@
 { stdenv
 , lib
+, meta
 , fetchurl
+, unzip
 , mpv
 , electron_24
 , makeDesktopItem
@@ -14,7 +16,7 @@ stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchurl {
-    url = "https://github.com/jeffvli/feishin/releases/download/v${version}/${appname}-${version}-mac-x64.zip"
+    url = "https://github.com/jeffvli/feishin/releases/download/v${version}/${appname}-${version}-mac-x64.zip";
     hash = "sha256-WzU/Yd3cNMIpmkKWC29mQlviYXiYV5k8+80iyzilPGc=";
   };
 
