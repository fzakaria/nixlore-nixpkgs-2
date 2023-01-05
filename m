From: "Markus Mayr" <markus.mayr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rapid-photo-downloader: fix GI_TYPELIB_PATH
Date: Thu, 05 Jan 2023 12:26:40 +0000
Message-ID: <209154.patch.4844aec0b416@nixpkgs.nixlore.dev>
In-Reply-To: <209154@nixpkgs.nixlore.dev>
References: <209154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209154/commits/4844aec0b4161cf2393bc12c5db20cc76ac829b3
X-GitHub-Login: marmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/rapid-photo-downloader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
index f9120ca0ee48..5ddc7504f3c4 100644
--- a/pkgs/applications/graphics/rapid-photo-downloader/default.nix
+++ b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
@@ -69,7 +69,7 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
 
   preFixup = ''
     makeWrapperArgs+=(
-      --set GI_TYPELIB_PATH "$GI_TYPELIB_PATH"
+      --set GI_TYPELIB_PATH "$GI_TYPELIB_PATH:${lib.makeSearchPath "lib/girepository-1.0" [ libnotify gdk-pixbuf libgudev udisks gexiv2 gst_all_1.gstreamer.out ]}"
       --set PYTHONPATH "$PYTHONPATH"
       --prefix PATH : "${lib.makeBinPath [ exiftool vmtouch ]}"
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libmediainfo ]}"
