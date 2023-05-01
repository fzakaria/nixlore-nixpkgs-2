From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: remove version from name in desktopItem
Date: Mon, 01 May 2023 07:24:08 +0000
Message-ID: <229238.patch.16c80ce91184@nixpkgs.nixlore.dev>
In-Reply-To: <229238@nixpkgs.nixlore.dev>
References: <229238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229238/commits/16c80ce91184447e2f4a8271bd8e75be644bc80c
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the version in the name attribute of the desktop item led to
some issues with desktop environments that expect the name to remain
unchanged.
---
 pkgs/applications/office/zotero/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
index 3abf9f16b080..35178fd4a9a1 100644
--- a/pkgs/applications/office/zotero/default.nix
+++ b/pkgs/applications/office/zotero/default.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
   '';
 
   desktopItem = makeDesktopItem {
-    name = "zotero-${version}";
+    name = "zotero";
     exec = "zotero -url %U";
     icon = "zotero";
     comment = meta.description;
