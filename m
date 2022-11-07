From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt514.qt5.qtwebengine: only apply patch on
Date: Mon, 07 Nov 2022 14:13:17 +0000
Message-ID: <200027.patch.418dc9b79c4c@nixpkgs.nixlore.dev>
In-Reply-To: <200027@nixpkgs.nixlore.dev>
References: <200027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200027/commits/418dc9b79c4c9ac83c73a7befa0957cbdc879237
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v5.15+, fix:

substitute(): ERROR: file 'third_party/harfbuzz-ng/src/src/update-unicode-tables.make' does not exist
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 120caae9a440..47b5e6ae31df 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -44,7 +44,8 @@ qtModule {
   # which cannot be set at the same time as -Wformat-security
   hardeningDisable = [ "format" ];
 
-  postPatch = ''
+  postPatch =
+    lib.optionalString (lib.versionAtLeast qtCompatVersion "5.15") ''
     # Patch Chromium build tools
     (
       cd src/3rdparty/chromium;
