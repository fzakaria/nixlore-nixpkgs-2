From: "iopq" <iop_jr@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray: fix GUI compatibility
Date: Sun, 09 Apr 2023 08:21:23 +0000
Message-ID: <225390.patch.bfb7a581c85a@nixpkgs.nixlore.dev>
In-Reply-To: <225390@nixpkgs.nixlore.dev>
References: <225390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225390/commits/bfb7a581c85a74bffca2f459e698a07fa8a3c987
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the package itself will look for assets in both folders, ./xray and ./v2ray the GUIs don't always support this, so since we use the v2ray-assets we should also set the V2RAY_LOCATION_ASSET variable to hint them to look at the ./v2ray folder
---
 pkgs/tools/networking/xray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
index 621de22e4c00..7b6282907dcc 100644
--- a/pkgs/tools/networking/xray/default.nix
+++ b/pkgs/tools/networking/xray/default.nix
@@ -51,7 +51,7 @@ buildGoModule rec {
 
   postFixup = ''
     wrapProgram $out/bin/xray \
-      --suffix XRAY_LOCATION_ASSET : $assetsDrv/share/v2ray
+      --suffix V2RAY_LOCATION_ASSET : $assetsDrv/share/v2ray
   '';
 
   passthru = {
