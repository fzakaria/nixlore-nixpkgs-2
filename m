From: "Jean-Philippe Braun" <eon@patapon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonixd: fix desktop file
Date: Thu, 16 Feb 2023 11:49:03 +0000
Message-ID: <216630.patch.3028ce63c423@nixpkgs.nixlore.dev>
In-Reply-To: <216630@nixpkgs.nixlore.dev>
References: <216630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216630/commits/3028ce63c423bc7017728974cd63a3b7715c6046
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sonixd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/sonixd/default.nix b/pkgs/applications/audio/sonixd/default.nix
index 49c22a3aa4d7..5be211224e2f 100644
--- a/pkgs/applications/audio/sonixd/default.nix
+++ b/pkgs/applications/audio/sonixd/default.nix
@@ -20,6 +20,9 @@ appimageTools.wrapType2 rec {
 
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
 
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+
     install -m 444 -D ${appimageContents}/${pname}.png \
       $out/share/icons/hicolor/1024x1024/apps/${pname}.png
   '';
