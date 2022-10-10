From: "Lux" <lux@lux.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgithg: 21.2.2 -> 21.2.4 and fix it
Date: Mon, 10 Oct 2022 10:50:03 +0000
Message-ID: <195354.patch.6be35d5ad45e@nixpkgs.nixlore.dev>
In-Reply-To: <195354@nixpkgs.nixlore.dev>
References: <195354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195354/commits/6be35d5ad45ebdc84e97a007d1f9dc2c6233ccc7
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/smartgithg/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
index 932f4847c281..32c3025822b6 100644
--- a/pkgs/applications/version-management/smartgithg/default.nix
+++ b/pkgs/applications/version-management/smartgithg/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "smartgithg";
-  version = "21.2.2";
+  version = "21.2.4";
 
   src = fetchurl {
     url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.gz";
-    sha256 = "10v6sg0lmjby3v8g3sk2rzzvdx5p69ia4zz2c0hbf30rk0p6gqn3";
+    sha256 = "sha256-lDCtQCVXEBQFIpBBo1lmb7tBu4OGBZDn31mLq0vYxTM=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
@@ -43,9 +43,12 @@ stdenv.mkDerivation rec {
     sed -i '/ --login/d' bin/smartgit.sh
     mkdir -pv $out/{bin,share/applications,share/icons/hicolor/scalable/apps/}
     cp -av ./{dictionaries,lib} $out/
-    cp -av bin/smartgit.sh $out/bin/smartgit
     ln -sfv $out/bin/smartgit $out/bin/smartgithg
 
+    echo "#!/usr/bin/env bash" > $out/bin/smartgithg
+    cat bin/smartgit.sh >> $out/bin/smartgit
+    chmod +x $out/bin/smartgit
+
     cp -av $desktopItem/share/applications/* $out/share/applications/
     for icon_size in 32 48 64 128 256; do
         path=$icon_size'x'$icon_size
