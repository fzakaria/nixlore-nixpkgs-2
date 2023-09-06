From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] holochain-launcher: workaround webkit issue
Date: Wed, 06 Sep 2023 19:00:04 +0000
Message-ID: <253685.patch.d78e1e1db197@nixpkgs.nixlore.dev>
In-Reply-To: <253685@nixpkgs.nixlore.dev>
References: <253685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253685/commits/d78e1e1db197bd06418581044006b80a941ae4b8
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this workaround was required when testing on a non-nixos system
---
 pkgs/applications/misc/holochain-launcher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/holochain-launcher/default.nix b/pkgs/applications/misc/holochain-launcher/default.nix
index 6d9697914cbd..f2be253e3fac 100644
--- a/pkgs/applications/misc/holochain-launcher/default.nix
+++ b/pkgs/applications/misc/holochain-launcher/default.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
     # without this the DevTools will just display an unparsed HTML file (see https://github.com/tauri-apps/tauri/issues/5711#issuecomment-1336409601)
     gappsWrapperArgs+=(
       --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
     )
   '';
 
