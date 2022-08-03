From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] sharedown: use electron.exec to run electron
Date: Wed, 03 Aug 2022 20:24:22 +0000
Message-ID: <185050.patch.18809fbd8f09@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050/commits/18809fbd8f090f9983d5f324f4f9e6ed10318916
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sharedown/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sharedown/default.nix b/pkgs/tools/misc/sharedown/default.nix
index e11ec730a086..dc4b9476d22b 100644
--- a/pkgs/tools/misc/sharedown/default.nix
+++ b/pkgs/tools/misc/sharedown/default.nix
@@ -102,7 +102,7 @@ stdenvNoCC.mkDerivation rec {
       cp build/icon.png "$out/share/icons/hicolor/512x512/apps/Sharedown.png"
 
       # Install electron wrapper script
-      makeWrapper "${electron}/bin/electron" "$out/bin/Sharedown" \
+      makeWrapper "${electron.exec}" "$out/bin/Sharedown" \
         --add-flags "$out/share/Sharedown" \
         --prefix PATH : "${binPath}" \
         --set PUPPETEER_EXECUTABLE_PATH "${chromium}/bin/chromium"
