From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mupdf: Generate desktop item when appropriate
Date: Mon, 21 Mar 2022 14:32:54 +0000
Message-ID: <165117.patch.c8e9cc3ccce7@nixpkgs.nixlore.dev>
In-Reply-To: <165117@nixpkgs.nixlore.dev>
References: <165117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165117/commits/c8e9cc3ccce73e1db2bdb84916f91eb63f207faf
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop item is useful when any of the viewer binaries is built, be
that `mupdf-x11` or `mupdf-gl`.
---
 pkgs/applications/misc/mupdf/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 50a63b9869a1..cc50387a28e1 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -116,11 +116,14 @@ stdenv.mkDerivation rec {
     EOF
 
     moveToOutput "bin" "$bin"
-  '' + lib.optionalString enableX11 ''
-    ln -s "$bin/bin/mupdf-x11" "$bin/bin/mupdf"
+  '' + lib.optionalString (enableX11 || enableGL) ''
     mkdir -p $bin/share/icons/hicolor/48x48/apps
     cp docs/logo/mupdf.png $bin/share/icons/hicolor/48x48/apps
-  '';
+  '' + (if enableGL then ''
+    ln -s "$bin/bin/mupdf-gl" "$bin/bin/mupdf"
+  '' else lib.optionalString (enableX11) ''
+    ln -s "$bin/bin/mupdf-x11" "$bin/bin/mupdf"
+  '');
 
   enableParallelBuilding = true;
 
